# -*- coding:utf-8 -*-
"""
@Time : 2022/5/15 11:52 PM
@Maintainer: dgos
@Des: role schemas
"""
from datetime import datetime
from typing import List, Optional

from pydantic import BaseModel, Field

from schemas.base import ResAntTable


class CreateRole(BaseModel):
    role_name: str = Field(min_length=3, max_length=25)
    role_status: Optional[bool] = False
    role_desc: Optional[str] = Field(None, max_length=255)


class UpdateRole(BaseModel):
    id: int
    role_name: str
    role_status: Optional[bool] = None
    role_desc: Optional[str] = None


class RoleItem(BaseModel):
    id: int
    key: int
    role_name: str
    role_status: Optional[bool] = None
    role_desc: Optional[str] = None
    create_time: datetime
    update_time: datetime


class RoleList(ResAntTable):
    data: List[RoleItem]


class SetAccess(BaseModel):
    role_id: int
    access: List[int] = Field(default=[], description="Permissions")


class CreateAccess(BaseModel):
    access_name: str = Field("test", description="Permission name")
    scopes: str = Field("test", description="Permissions")
    parent_id: int = 0
    is_check: bool = False
    is_menu: bool = False
