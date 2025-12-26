FROM alpine:latest

# تثبيت برنامج v2ray
RUN apk add --no-cache v2ray

# إعدادات المنفذ والثغرة
ENV PORT=8080
ENV SNI=iq.zain.com

# تشغيل السيرفر
CMD v2ray run -c /etc/v2ray/config.json
