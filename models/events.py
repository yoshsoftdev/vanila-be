# -*- coding:utf-8 -*-
"""
@Time : 2022/4/24 10:40 AM
@Author: me
@Des: email model
"""

from tortoise import fields
from tortoise.models import Model


# class TimestampMixin(Model):
#     create_time = fields.DatetimeField(
#         auto_now_add=True, description='created at')
#     update_time = fields.DatetimeField(auto_now=True, description="updated at")

#     class Meta:
#         abstract = True


class Events(Model):
    nama = fields.CharField(default='',max_length=500, description='id_person')
    pesan = fields.CharField(default='tess', max_length=500, description='lantai')
  
    class Meta:
        table_description = "Tabel pesan wa"
        table = "events"
