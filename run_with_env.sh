#!/bin/bash

# تحميل المتغيرات من ملف .env
if [ -f .env ]; then
  export $(grep GOOGLE_MAPS_API_KEY .env | xargs)
else
  echo ".env file not found!"
  exit 1
fi

# التأكد من أن المتغير تم تحميله
if [ -z "$GOOGLE_MAPS_API_KEY" ]; then
  echo "GOOGLE_MAPS_API_KEY is not set in .env"
  exit 1
fi

# تشغيل التطبيق مع تمرير المفتاح إلى flutter
flutter run --dart-define=GOOGLE_MAPS_API_KEY=$GOOGLE_MAPS_API_KEY
