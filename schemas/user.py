# -*- coding:utf-8 -*-
"""
@Time : 2022/4/27 5:29 PM
@Maintainer: dgos
@Des: schemas模型
"""
from datetime import datetime
from typing import List, Optional
from pydantic import BaseModel, Field

from schemas.base import BaseResp, ResAntTable


class CreateUser(BaseModel):
    username: str = Field(min_length=3, max_length=25)
    password: str = Field(min_length=6, max_length=255)
    user_phone: Optional[str] = Field(None)
    user_email: Optional[str] = Field(None)
    user_status: Optional[bool] = None
    remarks: Optional[str] = None
    roles: Optional[List[int]] = None


class UpdateUser(BaseModel):
    id: int
    username: Optional[str] = Field(None, min_length=3, max_length=25)
    password: Optional[str] = Field(None, min_length=6, max_length=255)
    user_phone: Optional[str] = Field(None)
    user_status: Optional[bool] = None
    remarks: Optional[str] = None
    full_name: str = Field(max_length=255)


class SetRole(BaseModel):
    user_id: int
    roles: Optional[List[int]] = Field(default=[], description="Role")


class AccountLogin(BaseModel):
    username:  Optional[str] = Field(None)
    password:  Optional[str] = Field(None)
    mobile:  Optional[str] = Field(None)
    captcha:  Optional[str] = Field(None)


class MobileLogin(BaseModel):
    mobile:  Optional[str] = None
    captcha:  Optional[str] = None


class ModifyMobile(BaseModel):
    mobile: str = Field(description="phone number")
    captcha: str = Field(min_length=6, max_length=6, description="6-digit verification code")


class UserInfo(BaseModel):
    username: str
    age: Optional[int] = None
    user_type: bool
    nickname: Optional[str] = None
    user_phone: Optional[str] = None
    user_email: Optional[str] = None
    full_name: Optional[str] = None
    scopes: Optional[List[str]] = None
    user_status: bool
    header_img: Optional[str] = None
    sex: int


class UserListItem(BaseModel):
    key: int
    id: int
    username: str
    age: Optional[int] = None
    user_type: bool
    nickname: Optional[str] = None
    user_phone: Optional[str] = None
    user_email: Optional[str] = None
    full_name: Optional[str] = None
    user_status: bool
    header_img: Optional[str] = None
    sex: int
    remarks: Optional[str] = None
    create_time: datetime
    update_time: datetime


class CurrentUser(BaseResp):
    data: UserInfo


class AccessToken(BaseModel):
    token: Optional[str] = None
    expires_in: Optional[int] = None


class UserLoginResponse(BaseResp):
    data: AccessToken


class UserListData(ResAntTable):
    data: List[UserListItem]


class UpdateUserInfo(BaseModel):
    nickname: Optional[str] = None
    user_email: Optional[str] = None
    header_img: Optional[str] = None
    user_phone: Optional[str] = Field(None, description="phone number")
    password: Optional[str] = Field(None, min_length=6, max_length=255, description="password")

class ChangePassword(BaseModel):
    username: str
    new_password: str