# -*- coding:utf-8 -*-
"""
@Time : 2022/4/24 10:15 AM
@Maintainer: dgos
@Des: mysql database - Simplified for login and roles only
"""

import os

from fastapi import FastAPI
from tortoise.contrib.fastapi import register_tortoise

# -----------------------Database configuration-----------------------------------
DB_ORM_CONFIG = {
    "connections": {
        "base": {
            'engine': 'tortoise.backends.mysql',
            "credentials": {
                'host': os.getenv('PJVMS_MYSQL_HOST', 'db'),
                'user': os.getenv('PJVMS_MYSQL_USER', 'root'),
                'password': os.getenv('PJVMS_MYSQL_PASSWORD', 'tetamudbpassword213'),
                'port': os.getenv('PJVMS_MYSQL_PORT', 3306),
                'database': os.getenv('PJVMS_MYSQL_DATABASE_NAME', 'tetamudb'),
            }
        }
    },
    "apps": {
        "base": {"models": ["models.base"], "default_connection": "base"},
        "device": {"models": ["models.device"], "default_connection": "base"}
    },
    'use_tz': True,
    'timezone': 'Asia/Jakarta'
}


async def register_mysql(app: FastAPI):
    # Register database
    register_tortoise(
        app,
        config=DB_ORM_CONFIG,
        generate_schemas=False,
        add_exception_handlers=False,
    )
