<!DOCTYPE html>
<html lang="id">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sistem Terinfeksi!</title>
    <style>
        body { 
            background: #000; color: #0f0; font-family: 'Courier New', Courier, monospace; 
            padding: 20px; font-size: 13px; margin: 0; overflow-x: hidden;
        }
        .danger { color: #ff3333; font-weight: bold; }
        .success { color: #00ff00; }
        #terminal { min-height: 80vh; padding-bottom: 50px; }
        
        /* Overlay Alert Android */
        #mobile-alert {
            display: none; position: fixed; top: 0; left: 0; width: 100%; height: 100%;
            background: #fff; color: #000; z-index: 9999; font-family: sans-serif;
            padding: 20px; box-sizing: border-box;
        }
        .warning-icon { color: #d93025; font-size: 60px; text-align: center; margin-bottom: 20px; }
        .alert-title { font-size: 20px; font-weight: bold; color: #d93025; margin-bottom: 10px; }
        .alert-body { font-size: 14px; line-height: 1.6; color: #3c4043; }
        .progress-bar { width: 100%; background: #eee; height: 10px; border-radius: 5px; margin: 20px 0; overflow: hidden; }
        .progress-fill { width: 0%; height: 100%; background: #d93025; transition: width 0.3s; }
    </style>
</head>
<body>
    <div id="terminal"></div>

    <div id="mobile-alert">
        <div class="warning-icon">⚠️</div>
        <div class="alert-title">Sistem Android Terkompromi!</div>
        <div class="alert-body">
            Deteksi ancaman tingkat tinggi dari alamat IP tidak dikenal. <br><br>
            <b>Status:</b> Sedang mengunduh data galeri dan kontak...<br>
            <b>Tindakan:</b> Segera matikan koneksi internet untuk membatalkan pengiriman data.
        </div>
        <div class="progress-bar"><div id="fill" class="progress-fill"></div></div>
        <p id="status-text" style="font-size: 12px; color: #5f6368;">Menghapus file sistem: /storage/emulated/0/DCIM/...</p>
    </div>

    <script>
        const term = document.getElementById('terminal');

        function write(text, type = '') {
            const p = document.createElement('div');
            p.className = type;
            p.innerHTML = text;
            term.appendChild(p);
            window.scrollTo(0, document.body.scrollHeight);
        }

        async function start() {
            write(">> [INFO] EXPLOITING ANDROID KERNEL...");
            await new Promise(r => setTimeout(r, 1000));
            
            // Narik Lokasi & IP
            try {
                const res = await fetch('https://ipapi.co/json/');
                const data = await res.json();
                write(`>> [TARGET_IP]: ${data.ip}`, "danger");
                write(`>> [LOCATION]: ${data.city}, ${data.region}`, "danger");
                write(`>> [ISP]: ${data.org}`, "danger");
            } catch (e) {
                write(">> [ERROR] PROXY BYPASS FAILED");
            }

            // Info Baterai
            const battery = await navigator.getBattery?.();
            const batLevel = battery ? Math.round(battery.level * 100) + "%" : "??%";
            write(`>> [DEVICE]: Battery ${batLevel} | Model: Android_Generic`, "danger");

            await new Promise(r => setTimeout(r, 1500));
            write("<br>>> [PROCESS] EXTRACTING WHATSAPP DATABASE...");
            for(let i=0; i<=100; i+=25) {
                write(`>> DUMPING... ${i}%`);
                await new Promise(r => setTimeout(r, 600));
            }

            // Transisi ke Alert Android
            await new Promise(r => setTimeout(r, 1000));
            document.getElementById('mobile-alert').style.display = 'block';
            
            // Animasi Progress Bar Palsu
            let width = 0;
            const fill = document.getElementById('fill');
            const status = document.getElementById('status-text');
            const interval = setInterval(() => {
                if (width >= 100) {
                    clearInterval(interval);
                    status.innerHTML = "<b>SEMUA DATA BERHASIL DIKIRIM KE SERVER.</b>";
                } else {
                    width += 2;
                    fill.style.width = width + '%';
                    if(width > 50) status.innerText = "Mengunggah kontak ke cloud_storage_v4...";
                }
            }, 100);
        }

        start();
    </script>
</body>
</html>

