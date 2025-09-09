# -*- coding:utf-8 -*-

# @Time : 2022/4/27 5:29 PM
# @Author: me
# @Des: Common Schema - Simplified for login and roles only

from pydantic import BaseModel


class LoginMaintenance(BaseModel):
    password: str