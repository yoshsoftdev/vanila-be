# -*- coding:utf-8 -*-
"""
@Time : 2022/4/27 5:29 PM
@Author: me
@Des: device Schema
"""
from datetime import datetime
from pydantic import Field, BaseModel, validator
from typing import Optional, List
from schemas.base import BaseResp, ResAntTable


class CreateDevice(BaseModel):
    name: str = Field(min_length=1, max_length=255)
    family: int
    building: Optional[int]
    floor: Optional[int]
    direction: Optional[int]
    ip_address: str = Field(min_length=1, max_length=25)
    username: str = Field(min_length=1, max_length=255)
    password: str = Field(min_length=1, max_length=255)
    

class UpdateDevice(CreateDevice):
    id: int


class DeviceItem(UpdateDevice):
    key: int
    id: int
    create_time: datetime
    update_time: datetime


class DeviceDelete(BaseModel):
    id: int




class DeviceListData(ResAntTable):
    data: List[DeviceItem]


