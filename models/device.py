# -*- coding:utf-8 -*-
"""
@Time : 2022/4/24 10:40 AM
@Author: me
@Des: device model
"""

from tortoise import fields
from tortoise.models import Model

class TimestampMixin(Model):
    create_time = fields.DatetimeField(auto_now_add=True, description='created at')
    update_time = fields.DatetimeField(auto_now=True, description="updated at")

    class Meta:
        abstract = True
        
class Device(TimestampMixin):
    name = fields.CharField(default='', max_length=255, description='name')
    family = fields.IntField(default=0, null=True, description='0 Unknown 1 Hikvision and 2 Legrand')
    building = fields.IntField(default=0, null=True, description='0 Unknown 1 Gedung DC and 2 Gedung Pengelola')
    floor = fields.IntField(default=0, null=True)
    direction = fields.IntField(default=0, null=True, description='0 None 1 In and 2 Out')
    ip_address = fields.CharField(default='', max_length=25, description='ip_address')
    username = fields.CharField(null=False, max_length=255, description="Username")
    password = fields.CharField(null=False, max_length=255, description="Password")
    # fields.OneToOneField("base.Device", related_name="device", on_delete=fields.CASCADE)

    class Meta:
        table_description = "Device Table"
        table = "device"
