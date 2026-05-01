#!/bin/bash

#الدالة

update_links_sources(){
echo "جاري البحث عن مصادر الروابط الجديدة.."
sleep 3 
sudo apt update && echo "تم الانتهاء "
sleep 3 
echo "جاري تركيب التحديثات"
sleep 3
echo "من فضلك انتظر 5 ثواني.."
sleep 5
sudo apt upgrade -y && echo -e  "تم الانتهاء من تركيب\n $(date +%F)"
sleep 3
echo "سوف يقوم النظام بحذف ملفات الارتباط المتكررة"
sleep 3
sudo apt autoremove -y
echo "تم الانتهاء : $(date +%F)"
}
update_links_sources

