# -*- coding:utf-8 -*-
"""
@Created on : 2022/4/22 22:02
@Maintainer: dgos
@Des: pjvms-backend event monitoring
"""

import os
from typing import Callable


from fastapi import FastAPI

from database.mysql import register_mysql

from config import settings


def startup(app: FastAPI) -> Callable:
    """
    pjvms starting
    :param app: FastAPI
    :return: start_app
    """
    async def app_start() -> None:
        # APP启动完成后触发
        print("pjvms-backend has been started")
        # 注册数据库
        await register_mysql(app)
        # 注入缓存到app state
        pass
    
    # #membuat folder tempphoto
    # tempPhotoPath = f"{settings.STATIC_DIR}/upload/tempphoto"
    # if not os.path.isdir(tempPhotoPath):
    #     os.makedirs(tempPhotoPath, exist_ok=True) #PYTHON
    #     # os.chmod(tempPhotoPath, 0o777)
    
    #membuat folder photo

    
    return app_start


def stopping(app: FastAPI) -> Callable:
    """
    pjvms stopping
    :param app: FastAPI
    :return: stop_app
    """
    async def stop_app() -> None:
        # APP停止时触发
        print("pjvms-backend stopping...")


    return stop_app
