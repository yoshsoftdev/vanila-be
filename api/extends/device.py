# -*- coding:utf-8 -*-
"""
@Time : 2022/4/27 5:24 PM
@Author: me
@Des: Device Management
"""
import os
import time

from api.endpoints.common import write_access_log
from core.Response import success, fail, res_antd
from models.device import Device
from schemas import device
from core.Utils import en_password, check_password, random_str
from core.Auth import create_access_token, check_permissions
from fastapi import Request, Query, APIRouter, Security, File, UploadFile
from config import settings
from typing import List
from tortoise.queryset import F


router = APIRouter(prefix='/device')


@router.post("", summary="Device Add", 
# dependencies=[Security(check_permissions, scopes=["device_add"])]
)
async def device_add(post: device.CreateDevice):
    """
    Device Add
    :param post: CreateDevice
    :return:
    """
    # Filter Devices
    get_device_name = await Device.get_or_none(name=post.name)
    get_device_ip_address = await Device.get_or_none(ip_address=post.ip_address)

    if get_device_name:
        return fail(msg=f"Device name {post.name} is exist!")
    if get_device_ip_address:
        return fail(msg=f"Device IP Address {post.ip_address} is exist!")

    # post.password = en_password(post.password)

    # Add User
    create_device = await Device.create(**post.dict())
    if not create_device:
        return fail(msg=f"Failed to create Device {post.name}!")
    return success(msg=f"Device {create_device.name} created successfully")


@router.delete("", summary="Device Delete", 
# dependencies=[Security(check_permissions, scopes=["device_delete"])])
)
async def device_del(req: Request, id: int):
    """
    Device Delete
    :param req:
    :return:
    """
    delete_action = await Device.filter(pk=id).delete()
    if not delete_action:
        return fail(msg=f"failed to delete {id}!")
    return success(msg="successfully deleted")


@router.put("", summary="Update Device", dependencies=[Security(check_permissions, scopes=["device_update"])])
async def device_update(post: device.UpdateDevice):
    """
    Update device information
    :param post:
    :return:
    """
    device_check = await Device.get_or_none(pk=post.id)
    if not device_check:
        return fail(msg="Device does not exist")
    if device_check.name != post.name:
        check = await Device.get_or_none(name=post.name)
        if check:
            return fail(msg=f"Device name {check.name} exist!")
    if device_check.ip_address != post.ip_address:
        check = await Device.get_or_none(ip_address=post.ip_address)
        if check:
            return fail(msg=f"Device ip_address {check.ip_address} exist!")

    data = post.dict()
    data.pop("id")
    await Device.filter(pk=post.id).update(**data)
    return success(msg="Updated!")


@router.get("",
            summary="Device List",
            response_model=device.DeviceListData,
            dependencies=[Security(check_permissions, scopes=["device_query"])]
            )
async def device_list(
        pageSize: int = 10,
        current: int = 1,
        name: str = Query(None),
        family: int = Query(None),
        building: int = Query(None),
        floor: int = Query(None),
        direction: int = Query(None),
        ip_address: str = Query(None),
        username: str = Query(None),
        create_time: str = Query(None),
        update_time: str = Query(None),

):
    """
    Get All Devices
    :return:
    """
    # Query Conditions
    query = {}
    if name:
        query.setdefault('name__icontains', name)
    if ip_address:
        query.setdefault('ip_address__icontains', ip_address)
    if family:
        query.setdefault('family', family)
    if building:
        query.setdefault('building', building)
    if floor:
        query.setdefault('floor', floor)
    if direction:
        query.setdefault('direction', direction)
    if username:
        query.setdefault('username', username)
    if create_time:
        query.setdefault('create_time__range', create_time)
    if update_time:
        query.setdefault('update_time__range', update_time)

    device_data = Device.annotate(key=F("id")).filter(**query).all()
    # Total
    total = await device_data.count()
    # Query
    data = await device_data.limit(pageSize).offset(pageSize * (current - 1)).order_by("-create_time") \
        .values(
        "key", "id", "name", "family", "building", "floor", "direction", "ip_address", "username", "password",
        "create_time", "update_time")

    return res_antd(code=True, data=data, total=total)
