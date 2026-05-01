#!bin/bash
#1-التأكد من وجود الملف المراد نسخة scripts متوفر او لا باستخدام الاداة if
#يجب ان نعرف الملف المراد نسخ اليه الجديد الى متغير $
folder_backup="backup_$(date +%F)"

if [ -d scripts ]; then

echo "نعم متوفر-جاري العمل"
mkdir "$folder_backup" && echo "جاري النسخ " && sleep 3 && cp -r scripts/* "$folder_backup/" &&
echo "تم نسخ ملفات سوف يتم عرض محتويات المجلد الاحتياطي"
sleep 3
ls $folder_backup
else 
echo "غير متوفر الملف الاصلي المدعو سكربت"
fi



