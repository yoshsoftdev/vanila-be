# -*- coding:utf-8 -*-
"""
@Time : 2022/6/16 6:17 PM
@Maintainer: dgos
@Des: public
"""
from asyncio import subprocess
from datetime import datetime
from fastapi import Request

from models.base import AccessLog


async def write_access_log(req: Request, user_id: int,  note: str = None):
    """
    Write access log
    :param user_id: User ID
    :param req: Request
    :param note: Remark
    :return:
    """
    data = {
        "user_id": user_id,
        "target_url": req.get("path"),
        "user_agent": req.headers.get('user-agent'),
        "request_params": {
            "method": req.method,
            "params": dict(req.query_params),
            "body": bytes(await req.body()).decode()
        },
        "ip": req.headers.get('x-forwarded-for'),
        "note": note
    }
    await AccessLog.create(**data)


IP_ADDRESSES = ["192.168.1.1", "8.8.8.8", "10.0.0.1"]

# Redis connection pool
redis_pool = None


async def ping_ip(ip):
    try:
        # Execute ping command
        result = subprocess.run(["ping", "-c", "1", ip], capture_output=True, timeout=5, text=True)
        if result.returncode == 0:
            return {"status": "online", "last_pinged": datetime.now().isoformat()}
        else:
            return {"status": "offline", "last_pinged": datetime.now().isoformat()}
    except subprocess.TimeoutExpired:
        return {"status": "timeout", "last_pinged": datetime.now().isoformat()}
