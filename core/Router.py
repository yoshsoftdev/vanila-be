# -*- coding:utf-8 -*-
"""
@Time : 2022/4/23 11:43 AM
@Maintainer: dgos
@Des: 路由聚合 - Simplified for API only
"""
from fastapi import APIRouter

from api.api import api_router

router = APIRouter()
# API路由
router.include_router(api_router)
