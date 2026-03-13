export default {
    async fetch(request, env, ctx) {
        const url = new URL(request.url);
        const API_URL = "https://stream.hospedandosites.com.br/cp/get_info.php?p=8022";
        const STREAM_URL = "https://stream.hospedandosites.com.br:8022/stream";
        const DEFAULT_IMG = "https://blog.segredin.com/wp-content/uploads/2024/04/7f734dd70ffa4c740309c5be684d39b66905cec6.png";
        const DJ_PLACEHOLDER = "https://cdn-icons-png.flaticon.com/512/1995/1995515.png";
        const RADIO_NAME = "Rádio MMM";
        const RADIO_URL = "https://radiommm.segredin.com"; // URL Deduzida do contexto
        const RADIO_DESC = "Rádio MMM - A melhor seleção musical do Grupo Segredin. Hits, lançamentos e clássicos para você ouvir online.";

        // AJAX Helper (se solicitado)
        if (url.searchParams.get('dados')) {
            try {
                const apiRes = await fetch(API_URL);
                const data = await apiRes.json();
                return new Response(JSON.stringify(data), {
                    headers: {
                        "Content-Type": "application/json",
                        "Access-Control-Allow-Origin": "*",
                        "Cache-Control": "no-store"
                    }
                });
            } catch (e) {
                return new Response(JSON.stringify({}), { headers: { "Content-Type": "application/json" } });
            }
        }

        // Renderização inicial (SSR)
        let data = {
            title: "Carregando...",
            art: DEFAULT_IMG,
            listeners: 0,
            ulistener: 0,
            bitrate: 128,
            history: [],
            djusername: "Auto DJ",
            djprofile: ""
        };

        try {
            const apiRes = await fetch(API_URL);
            if (apiRes.ok) {
                const json = await apiRes.json();
                data = { ...data, ...json };
            }
        } catch (e) { console.error(e); }

        const limparNomeJS = (nome) => {
            if (!nome || typeof nome !== "string") return "Música Desconhecida";
            return nome
                .replace(/^[\d\s\)\.\-]+/g, "")
                .replace(/\.(mp3|wav|flac|aac)/gi, "")
                .replace(/\(official.*?\)/gi, "")
                .replace(/\[.*?\]/g, "")
                .replace(/official audio/gi, "")
                .replace(/\s{2,}/g, " ")
                .trim();
        };

        const tituloInicial = limparNomeJS(data.title);
        const dynamicTitle = `▶ ${tituloInicial} | ${RADIO_NAME}`;
        const finalTitle = data.title === "Carregando..." ? `${RADIO_NAME} - Muito Mais Música` : dynamicTitle;

        const html = `
  <!DOCTYPE html>
  <html lang="pt-BR" class="scroll-smooth">
  <head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0, maximum-scale=1.0, user-scalable=no">
    <title>${finalTitle}</title>
    
    <!-- SEO & Meta Tags -->
    <meta name="description" content="${RADIO_DESC}">
    <meta name="keywords" content="radio online, web radio, musica, ouvir radio, segredin, radio mmm, pop, hits">
    <meta name="author" content="Grupo Segredin">
    <meta name="robots" content="index, follow">
    <link rel="canonical" href="${RADIO_URL}">
    
    <!-- Open Graph (Facebook/WhatsApp/LinkedIn) -->
    <meta property="og:type" content="music.radio_station">
    <meta property="og:url" content="${RADIO_URL}">
    <meta property="og:title" content="${finalTitle}">
    <meta property="og:description" content="Ouvindo agora: ${tituloInicial}. ${RADIO_DESC}">
    <meta property="og:image" content="${data.art || DEFAULT_IMG}">
    <meta property="og:image:width" content="600">
    <meta property="og:image:height" content="600">
    <meta property="og:site_name" content="${RADIO_NAME}">
    <meta property="og:locale" content="pt_BR">
    
    <!-- Twitter Card -->
    <meta name="twitter:card" content="summary_large_image">
    <meta name="twitter:url" content="${RADIO_URL}">
    <meta name="twitter:title" content="${finalTitle}">
    <meta name="twitter:description" content="Ouvindo agora: ${tituloInicial}. ${RADIO_DESC}">
    <meta name="twitter:image" content="${data.art || DEFAULT_IMG}">
    <meta name="twitter:creator" content="@osegredin">

    <!-- Icons -->
    <link rel="icon" href="${DEFAULT_IMG}" />
    <link rel="apple-touch-icon" href="${DEFAULT_IMG}">
    <meta name="theme-color" content="#000000">

    <!-- Styles -->
    <script src="https://cdn.tailwindcss.com"></script>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.1/css/all.min.css">
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@300;400;500;700;800&display=swap" rel="stylesheet">
    
    <!-- Structured Data (JSON-LD) -->
    <script type="application/ld+json">
    {
      "@context": "https://schema.org",
      "@type": "RadioStation",
      "name": "${RADIO_NAME}",
      "url": "${RADIO_URL}",
      "image": "${DEFAULT_IMG}",
      "description": "${RADIO_DESC}",
      "sameAs": [
        "https://instagram.com/osegredin",
        "https://youtube.com/@osegredin",
        "https://tiktok.com/@osegredin",
        "https://threads.net/@osegredin"
      ]
    }
    </script>

    <style>
      body { font-family: 'Plus Jakarta Sans', sans-serif; background: #050505; color: white; overflow-x: hidden; }
      
      .glass-nav {
          background: rgba(5, 5, 5, 0.95);
          backdrop-filter: blur(12px);
          -webkit-backdrop-filter: blur(12px);
          border-bottom: 1px solid rgba(255, 255, 255, 0.05);
      }
      
      .glass-panel {
          background: rgba(20, 20, 24, 0.8);
          backdrop-filter: blur(24px);
          -webkit-backdrop-filter: blur(24px);
          border: 1px solid rgba(255, 255, 255, 0.05);
      }
  
      input[type=range] { -webkit-appearance: none; background: transparent; }
      input[type=range]::-webkit-slider-thumb {
        -webkit-appearance: none; height: 12px; width: 12px; border-radius: 50%;
        background: white; margin-top: -4px; box-shadow: 0 2px 6px rgba(0,0,0,0.3);
      }
      input[type=range]::-webkit-slider-runnable-track {
        width: 100%; height: 4px; background: rgba(255,255,255,0.1); border-radius: 2px;
      }
  
      /* Scrollbar */
      ::-webkit-scrollbar { width: 8px; }
      ::-webkit-scrollbar-track { background: #050505; }
      ::-webkit-scrollbar-thumb { background: #333; border-radius: 4px; }
      ::-webkit-scrollbar-thumb:hover { background: #555; }

      /* Mobile Menu Animation */
      #mobile-menu { transition: all 0.3s ease-in-out; transform-origin: top; }
      #mobile-menu.hidden { display: none; }
    </style>
  </head>
  <body class="flex flex-col min-h-screen">
  
    <!-- Background Ambience -->
    <div class="fixed inset-0 -z-10 bg-black">
       <div class="absolute inset-0 bg-gradient-to-br from-indigo-900/20 via-black to-purple-900/20 opacity-50"></div>
       <img id="bg-art" src="${data.art}" class="w-full h-full object-cover opacity-20 blur-[100px] scale-110 transition-all duration-1000" onerror="this.src='${DEFAULT_IMG}'">
    </div>
  
    <!-- Navbar -->
    <nav class="fixed top-0 w-full z-50 glass-nav h-16 flex items-center justify-between px-4 lg:px-8 shadow-2xl">
        <div class="flex items-center gap-8 w-full justify-between lg:justify-start">
            <a href="/" class="flex items-center gap-2 group z-50 relative">               
               <span class="font-bold text-lg tracking-tight">Rádio <span class="text-yellow-400">MMM</span></span>
            </a>
            
            <!-- Desktop Menu -->
            <div class="hidden lg:flex items-center gap-6 text-sm font-medium text-white/60">
                <a href="#player" class="hover:text-yellow-400 transition">Player</a>
                <a href="#historico" class="hover:text-white transition">Histórico</a>
                <a href="#canais" class="hover:text-white transition">Canais</a>
                <a href="#parceiros" class="hover:text-white transition">Parceiros</a>
            </div>

            <!-- Mobile Hamburger -->
            <button id="menu-toggle" class="lg:hidden text-white/80 hover:text-white p-2 z-50 focus:outline-none">
                <i class="fa-solid fa-bars text-xl"></i>
            </button>
        </div>
        
        <!-- Mobile Dropdown Menu -->
        <div id="mobile-menu" class="hidden absolute top-16 left-0 w-full glass-nav flex flex-col items-center gap-6 py-8 border-b border-white/10 lg:hidden shadow-2xl">
             <a href="#player" class="text-white/80 hover:text-yellow-400 text-lg font-medium tracking-wide">Player</a>
             <a href="#historico" class="text-white/80 hover:text-white text-lg font-medium tracking-wide">Histórico</a>
             <a href="#canais" class="text-white/80 hover:text-white text-lg font-medium tracking-wide">Canais</a>
             <a href="#parceiros" class="text-white/80 hover:text-white text-lg font-medium tracking-wide">Parceiros</a>
        </div>
    </nav>
  
    <!-- Hero Section -->
    <header id="player" class="pt-24 pb-10 px-4 lg:px-8 max-w-7xl mx-auto w-full flex flex-col lg:flex-row gap-8 items-start justify-center min-h-[85vh]">
        
        <!-- Player Card -->
        <!-- FIX: Sticky only on LG screens, preventing it from covering content on mobile -->
        <div class="w-full max-w-md mx-auto lg:mx-0 order-1 lg:order-1 lg:sticky lg:top-24">
            <div class="glass-panel p-6 rounded-3xl shadow-2xl relative overflow-hidden group border border-white/10">
                
                <div class="relative aspect-square w-full rounded-2xl overflow-hidden mb-6 shadow-2xl bg-black/40">
                     <img id="album-art" src="${data.art}" class="w-full h-full object-cover transition-transform duration-700 group-hover:scale-105" onerror="this.src='${DEFAULT_IMG}'">
                     
                     <!-- Status Live -->
                     <div class="absolute top-3 right-3 bg-red-600/90 backdrop-blur-md text-white text-[10px] font-bold px-2.5 py-1 rounded-full uppercase tracking-wider flex items-center gap-1.5 shadow-lg border border-red-500/30">
                         <span class="w-1.5 h-1.5 bg-white rounded-full animate-pulse"></span> Ao Vivo
                     </div>
                </div>
  
                <div class="flex justify-between items-start mb-6">
                    <div class="flex-1 mr-4 overflow-hidden">
                        <h1 id="track-title" class="text-2xl font-bold leading-tight mb-1 truncate">${tituloInicial}</h1>
                        <div class="flex items-center gap-2 text-sm text-white/50 bg-white/5 px-2 py-1 rounded-full w-fit">
                            <img id="dj-img" src="${data.djprofile || DJ_PLACEHOLDER}" class="w-4 h-4 rounded-full object-cover ${(!data.djusername || data.djusername === 'No DJ') ? 'hidden' : ''}">
                            <span id="dj-name" class="font-medium">${data.djusername || 'Rádio MMM'}</span>
                        </div>
                    </div>
                </div>
  
                <!-- Extra Info (Listeners/Bitrate) -->
                <div class="flex items-center justify-between text-[11px] uppercase font-bold text-white/40 tracking-widest mb-6 px-1">
                    <div class="flex items-center gap-4">
                        <span title="Ouvintes únicos: ${data.unique_listeners}"><i class="fa-solid fa-users mr-1"></i> <span id="listeners" class="text-white">${data.listeners}</span></span>
                        <span><i class="fa-solid fa-wifi mr-1"></i> <span id="bitrate">${data.bitrate}</span> KBPS</span>
                    </div>
                </div>
  
                <!-- Progress visualizer -->
                <div class="w-full h-1.5 bg-white/10 rounded-full mb-8 overflow-hidden">
                    <div id="progress-bar" class="h-full bg-gradient-to-r from-yellow-500 to-orange-600 w-full animate-pulse opacity-80"></div>
                </div>
  
                <!-- Controls -->
                <div class="flex items-center justify-between pb-2 px-2">
                    <span class="text-xs text-white/30 font-mono" id="time-current">LIVE</span>
                    
                    <button id="btnPlay" class="w-16 h-16 bg-white text-black rounded-full flex items-center justify-center hover:scale-110 active:scale-95 transition-all shadow-[0_0_30px_rgba(255,255,255,0.2)] mx-4">
                         <i id="playIcon" class="fa-solid fa-play text-2xl ml-1"></i>
                         <i id="loadingIcon" class="fa-solid fa-circle-notch fa-spin text-2xl hidden"></i>
                    </button>
  
                    <div class="group/vol relative flex items-center gap-2 w-24">
                         <i class="fa-solid fa-volume-low text-white/50 hover:text-white cursor-pointer transition text-sm"></i>
                         <input type="range" id="volume" min="0" max="1" step="0.05" value="1" class="w-full h-1 bg-white/20 rounded-full cursor-pointer hover:h-1.5 transition-all">
                    </div>
                </div>
  
            </div>
        </div>
  
        <!-- Main Content Area -->
        <div class="flex-1 w-full space-y-8 order-2 lg:order-2 max-w-2xl">
            
            <!-- History Section -->
            <div id="historico" class="pt-4 scroll-mt-24">
                <div class="flex items-center justify-between mb-4 px-2">
                    <h3 class="text-lg font-bold flex items-center gap-2"><i class="fa-solid fa-clock-rotate-left text-yellow-500"></i> Histórico</h3>
                </div>
                <!-- Initial loading state will be replaced by JS -->
                <div class="glass-panel rounded-2xl p-0 overflow-hidden border border-white/10" id="history-container">
                    <div class="p-8 text-center text-white/30 text-sm">Carregando histórico com capas...</div>
                </div>
            </div>
  
            <!-- Canais Section -->
            <div id="canais" class="pt-8 scroll-mt-24">
                <h3 class="text-lg font-bold mb-4 px-2 flex items-center gap-2"><i class="fa-solid fa-hashtag text-purple-500"></i> Canais & Links</h3>
                <div class="grid grid-cols-1 md:grid-cols-2 gap-3">
                    
                    <!-- Social Links -->
                    <a href="https://instagram.com/osegredin" target="_blank" class="flex items-center gap-3 p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-pink-500/50 transition group">
                        <div class="w-10 h-10 rounded-full bg-gradient-to-tr from-yellow-400 via-pink-500 to-purple-600 flex items-center justify-center text-white text-lg shadow-lg">
                            <i class="fa-brands fa-instagram"></i>
                        </div>
                        <div>
                            <p class="font-bold text-sm">Instagram</p>
                            <p class="text-xs text-white/40">@osegredin</p>
                        </div>
                    </a>
  
                    <!-- Added Spotify Link -->
                    <a href="https://open.spotify.com/show/2lzTP4lmHFBuObODuqtWmP" target="_blank" class="flex items-center gap-3 p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-yellow-500/50 transition group">
                        <div class="w-10 h-10 rounded-full bg-green-500 flex items-center justify-center text-black text-lg shadow-lg">
                            <i class="fa-brands fa-spotify"></i>
                        </div>
                        <div>
                            <p class="font-bold text-sm">Podcast</p>
                            <p class="text-xs text-white/40">Segredin Cast</p>
                        </div>
                    </a>
  
                    <a href="https://blog.segredin.com" target="_blank" class="flex items-center gap-3 p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-blue-500/50 transition group">
                        <div class="w-10 h-10 rounded-full bg-blue-600 flex items-center justify-center text-white text-lg shadow-lg">
                            <i class="fa-solid fa-pen-nib"></i>
                        </div>
                        <div>
                            <p class="font-bold text-sm">Portal</p>
                            <p class="text-xs text-white/40">blog.segredin.com</p>
                        </div>
                    </a>
  
                    <a href="https://threads.net/@osegredin" target="_blank" class="flex items-center gap-3 p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-white/50 transition group">
                        <div class="w-10 h-10 rounded-full bg-black border border-white/20 flex items-center justify-center text-white text-lg shadow-lg">
                            <i class="fa-brands fa-threads"></i>
                        </div>
                        <div>
                            <p class="font-bold text-sm">Threads</p>
                            <p class="text-xs text-white/40">@osegredin</p>
                        </div>
                    </a>
  
                    <a href="https://tiktok.com/@osegredin" target="_blank" class="flex items-center gap-3 p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-cyan-500/50 transition group">
                        <div class="w-10 h-10 rounded-full bg-black border border-cyan-500/30 flex items-center justify-center text-white text-lg shadow-lg">
                            <i class="fa-brands fa-tiktok"></i>
                        </div>
                        <div>
                            <p class="font-bold text-sm">TikTok</p>
                            <p class="text-xs text-white/40">@osegredin</p>
                        </div>
                    </a>
  
                    <a href="https://youtube.com/@osegredin" target="_blank" class="flex items-center gap-3 p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-red-600/50 transition group">
                        <div class="w-10 h-10 rounded-full bg-red-600 flex items-center justify-center text-white text-lg shadow-lg">
                            <i class="fa-brands fa-youtube"></i>
                        </div>
                        <div>
                            <p class="font-bold text-sm">YouTube</p>
                            <p class="text-xs text-white/40">@osegredin</p>
                        </div>
                    </a>
  
                </div>
            </div>
  
            <!-- Segreverso -->
            <div id="parceiros" class="pt-8 scroll-mt-24">
                 <h3 class="text-lg font-bold mb-4 px-2 flex items-center gap-2"><i class="fa-solid fa-rocket text-orange-500"></i> Segreverso</h3>
                 <div class="space-y-3">
                      <a href="https://asverso.segredin.com" target="_blank" class="block p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-white/20 transition group">
                          <div class="flex justify-between items-center">
                              <span class="font-bold">Asverso</span>
                              <i class="fa-solid fa-arrow-up-right-from-square text-xs text-white/30 group-hover:text-white transition"></i>
                          </div>
                          <p class="text-xs text-white/40 mt-1">asverso.segredin.com</p>
                      </a>
  
                      <a href="https://fitty.segredin.com" target="_blank" class="block p-4 rounded-xl bg-white/5 hover:bg-white/10 border border-white/5 hover:border-white/20 transition group">
                          <div class="flex justify-between items-center">
                              <span class="font-bold">Fitty Fórum</span>
                              <i class="fa-solid fa-arrow-up-right-from-square text-xs text-white/30 group-hover:text-white transition"></i>
                          </div>
                          <p class="text-xs text-white/40 mt-1">fitty.segredin.com</p>
                      </a>
  
                      <a href="https://assuperlistas.com" target="_blank" class="block p-4 rounded-xl bg-gradient-to-r from-purple-900/40 to-indigo-900/40 hover:from-purple-900/60 transition border border-purple-500/20 group">
                          <div class="flex justify-between items-center">
                              <span class="font-bold text-purple-200"><i class="fa-solid fa-handshake mr-2"></i> As Super Listas</span>
                              <i class="fa-solid fa-arrow-up-right-from-square text-xs text-purple-300/50 group-hover:text-purple-200 transition"></i>
                          </div>
                          <p class="text-xs text-purple-300/40 mt-1">assuperlistas.com</p>
                      </a>
                 </div>
            </div>
  
        </div>
  
    </header>
  
    <footer class="mt-auto border-t border-white/5 bg-black/40 py-8 text-center">
        <div class="max-w-7xl mx-auto px-4">
            <p class="text-xs text-white/30">&copy; ${new Date().getFullYear()} Grupo Segredin. Todos os direitos reservados.</p>
        </div>
    </footer>
  
    <audio id="audioPlayer" src="${STREAM_URL}" preload="none"></audio>
    
    <script>
      // Clean Names Function
      function limparNome(nome) {
          if (!nome || typeof nome !== "string") return "Música Desconhecida";
          return nome
            .replace(/^[\\d\\s\\)\\.\\-]+/g, "")
            .replace(/\\.(mp3|wav|flac|aac)/gi, "")
            .replace(/\\(official.*?\\)/gi, "")
            .replace(/official audio/gi, "")
            .replace(/\\s{2,}/g, " ")
            .trim();
      }

      // iTunes Cover Fetcher
      const coverCache = {};
      async function getExternalCover(term) {
        if(!term) return '${DEFAULT_IMG}';
        const query = limparNome(term);
        if(coverCache[query]) return coverCache[query];

        try {
            const res = await fetch('https://itunes.apple.com/search?term=' + encodeURIComponent(query) + '&entity=song&limit=1');
            const json = await res.json();
            if(json.results && json.results.length > 0) {
                const url = json.results[0].artworkUrl100.replace('100x100', '600x600');
                coverCache[query] = url;
                return url;
            }
        } catch(e) {}
        
        return '${DEFAULT_IMG}';
      }
  
      const audio = document.getElementById('audioPlayer');
      const btnPlay = document.getElementById('btnPlay');
      const playIcon = document.getElementById('playIcon');
      const loadIcon = document.getElementById('loadingIcon');
      const bgArt = document.getElementById('bg-art');
      const artImg = document.getElementById('album-art');
      const titleEl = document.getElementById('track-title');
      const volumeSlider = document.getElementById('volume');
      
      // Mobile Menu Logic
      const menuToggle = document.getElementById('menu-toggle');
      const mobileMenu = document.getElementById('mobile-menu');
      if(menuToggle && mobileMenu) {
          menuToggle.addEventListener('click', () => {
              mobileMenu.classList.toggle('hidden');
              const icon = menuToggle.querySelector('i');
              if(mobileMenu.classList.contains('hidden')) {
                  icon.classList.replace('fa-xmark', 'fa-bars');
              } else {
                  icon.classList.replace('fa-bars', 'fa-xmark');
              }
          });
          
          // Close on link click
          mobileMenu.querySelectorAll('a').forEach(link => {
              link.addEventListener('click', () => {
                  mobileMenu.classList.add('hidden');
                  menuToggle.querySelector('i').classList.replace('fa-xmark', 'fa-bars');
              });
          });
      }
      
      let isPlaying = false;
  
      if(volumeSlider) {
          volumeSlider.addEventListener('input', (e) => { audio.volume = e.target.value; });
      }
  
      async function togglePlay() {
        if (audio.paused) {
          playIcon.classList.add('hidden');
          loadIcon.classList.remove('hidden');
          audio.src = '';
          audio.src = '${STREAM_URL}?t=' + Date.now();
          audio.load();
          try {
            await audio.play();
            isPlaying = true;
            updateUIState();
          } catch (err) {
            playIcon.classList.remove('hidden');
            loadIcon.classList.add('hidden');
            console.error(err);
          }
        } else {
          audio.pause();
          audio.src = ''; 
          isPlaying = false;
          updateUIState();
        }
      }
  
      function updateUIState() {
        loadIcon.classList.add('hidden');
        playIcon.classList.remove('hidden');
        if (isPlaying) {
          playIcon.classList.replace('fa-play', 'fa-pause');
          playIcon.classList.remove('ml-1');
        } else {
          playIcon.classList.replace('fa-pause', 'fa-play');
          playIcon.classList.add('ml-1');
        }
      }
  
      audio.addEventListener('playing', () => { isPlaying = true; updateUIState(); });
      audio.addEventListener('waiting', () => { playIcon.classList.add('hidden'); loadIcon.classList.remove('hidden'); });
      btnPlay.addEventListener('click', togglePlay);
  
      async function updateRadio() {
        try {
          const res = await fetch('?dados=1');
          if(!res.ok) return;
          const data = await res.json();
          
          const cleanTitle = limparNome(data.title);
          
          if(titleEl.innerText !== cleanTitle) {
             titleEl.innerText = cleanTitle;
             document.title = "▶ " + cleanTitle;
             
             if(data.art && data.art !== artImg.src) {
               artImg.src = data.art;
               bgArt.src = data.art;
             }
             updateMediaSession(cleanTitle, data.djusername, data.art);
          }
          
          // Listeners logic - simplified
          const lMain = document.getElementById('listeners');
          const bitrate = document.getElementById('bitrate');
          
          if(lMain) {
             lMain.innerText = data.listeners;
             lMain.parentElement.title = "Ouvintes únicos: " + data.unique_listeners;
          }
          if(bitrate) bitrate.innerText = data.bitrate;
  
          // DJ
          const djName = document.getElementById('dj-name');
          const djImg = document.getElementById('dj-img');
          
          if(data.djusername && data.djusername !== 'No DJ' && data.djusername !== 'Auto DJ') {
              djName.innerText = data.djusername;
              djImg.src = data.djprofile || '${DJ_PLACEHOLDER}';
              djImg.classList.remove('hidden');
              djImg.parentElement.classList.remove('hidden');
          } else {
              if(djImg && djImg.parentElement) djImg.parentElement.classList.add('hidden');
          }
  
          // History
          await updateHistory(data.history);
  
        } catch(e) { console.error(e); }
      }
  
      async function updateHistory(historyData) {
          if(!historyData || !Array.isArray(historyData)) return;
          
          const listContainer = document.getElementById('history-container');
          const firstSong = historyData[0] || "";
          if(listContainer.dataset.last === JSON.stringify(firstSong)) return;
          listContainer.dataset.last = JSON.stringify(firstSong);

          let html = '';
          const items = historyData.slice(0, 15);
          
          for(const song of items) {
             let sTitle = (typeof song === 'object') ? song.title : song;
             let sArt = (typeof song === 'object' && song.art) ? song.art : await getExternalCover(sTitle);
             
             html += \`
            <div class="flex items-center gap-3 p-3 rounded-xl hover:bg-white/5 transition group cursor-pointer border-b border-white/5 last:border-0 animate-fade-in">
                <div class="w-10 h-10 rounded-lg bg-white/5 flex-shrink-0 overflow-hidden shadow-lg relative">
                    <img src="\${sArt}" class="w-full h-full object-cover group-hover:scale-110 transition duration-500" onerror="this.src='${DEFAULT_IMG}'">
                </div>
                <div class="flex-1 min-w-0">
                    <p class="text-xs font-bold text-white/90 truncate">\${limparNome(sTitle)}</p>
                    <p class="text-[10px] text-white/50 uppercase tracking-wider mt-0.5">Tocado Recentemente</p>
                </div>
            </div>
            \`;
          }
          
          listContainer.innerHTML = html;
      }
  
      function updateMediaSession(title, artist, artwork) {
        if ('mediaSession' in navigator) {
          navigator.mediaSession.metadata = new MediaMetadata({
            title: title, artist: artist || "Radio MMM",
            artwork: [{ src: artwork || '${DEFAULT_IMG}', sizes: '512x512', type: 'image/png' }]
          });
          navigator.mediaSession.setActionHandler('play', togglePlay);
          navigator.mediaSession.setActionHandler('pause', togglePlay);
        }
      }
  
      setInterval(updateRadio, 10000);
      updateMediaSession(titleEl.innerText, document.getElementById('dj-name').innerText, artImg.src);
    </script>
  </body>
  </html>
      `;

        return new Response(html, {
            headers: { "content-type": "text/html;charset=UTF-8" },
        });
    },
};
