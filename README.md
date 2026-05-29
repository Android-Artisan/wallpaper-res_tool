# wallpaper-res_tool
- this tool is dirty and wont fully port animations fully, it is just to have the images on a custom rom

## must be on x86_64 linux

### clone repo
```bash
git clone https://github.com/Android-Artisan/wallpaper-res_tool.git
```

### cd to repo
```bash
cd wallpaper-res_tool
```

### run buildenv.sh
- you must have the wallpaper res that you want to add for it to work on the latest software
```bash
. buildenv.sh "/path/to/wallpaper-res.apk"
```

### start building
```bash
wallpaper
```

## once the build is finished you can find the new wallpaper-res.apk in
```
out/wallpaper-res.apk
```
