# -*- coding:utf-8 -*-
"""
@Created on : 2022/4/22 22:02
@Maintainer: dgos
@Des: api路由 - Simplified for login and roles only
"""
from fastapi import APIRouter

from api.endpoints import role, user
from api.extends import device

api_router = APIRouter(prefix="/api/v1")

# Keep only user management (for login) and role management
api_router.include_router(user.router, prefix='/admin',
                          tags=["User Management"])
api_router.include_router(role.router, prefix='/admin',
                          tags=["Role management"])
api_router.include_router(device.router, prefix='/device', tags=["Device"])

