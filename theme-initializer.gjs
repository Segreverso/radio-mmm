import { apiInitializer } from "discourse/lib/api";

export default apiInitializer("0.8", (api) => {
  // ============ CSS PARA O PLAYER ============
  const CSS = `
    /* CONTAINER PRINCIPAL - LARGURA LIMITADA APENAS NO DESKTOP */
.rmmm-player-container {
  display: flex;
  align-items: center;
  gap: 10px;
  height: 50px;
  position: relative;
  
  /* ESPAÇAMENTO PADRÃO */
  margin-left: 15px;
  margin-right: 15px;
  min-width: 180px;
}

/* DESKTOP (≥1100px) - LIMITAÇÃO DE ESPAÇO E CORREÇÕES */
@media (min-width: 1100px) {
  .rmmm-player-container {
    max-width: 300px;
    min-width: 200px;
    margin-left: 20px;
    margin-right: 20px;
  }
  
  /* SE ESTIVER NO HEADER-RIGHT, MENOR AINDA */
  .header-right .rmmm-player-container {
    max-width: 280px;
    min-width: 180px;
    margin-left: 15px;
    margin-right: 15px;
  }
  
  /* BORDA DE SEPARAÇÃO MAIS SUTIL */
  .header-right .rmmm-player-container {
    padding-right: 12px;
    border-right: 1px solid rgba(0, 0, 0, 0.08);
  }
  
  .dark .header-right .rmmm-player-container {
    border-right: 1px solid rgba(255, 255, 255, 0.08);
  }
  
  /* AJUSTE ESPECÍFICO DO CONTROLE DE VOLUME NO DESKTOP */
  .rmmm-volume-control {
    display: flex;
    align-items: center;
    gap: 6px;
    
    /* LARGURA FIXA PEQUENA */
    width: 60px;
    min-width: 60px;
    max-width: 60px;
    flex-shrink: 0;
    
    opacity: 0.8;
    transition: opacity 0.3s ease;
  }
  
  /* QUANDO HÁ MUITOS ÍCONES, ESCONDER VOLUME */
  @media (max-width: 1300px) {
    .rmmm-volume-control {
     
    }
  }
  
  /* INFO DA TRACK - COM OVERFLOW CONTROLADO APENAS NO DESKTOP */
  .rmmm-track-info {
    max-width: calc(100% - 80px); /* RESERVA ESPAÇO PARA OS OUTROS ELEMENTOS */
  }
}

/* TABLET (768px-1099px) - MANTÉM LAYOUT ORIGINAL */
@media (min-width: 768px) and (max-width: 1099px) {
  .rmmm-player-container {
    min-width: 160px;
    margin-left: 12px;
    margin-right: 12px;
    gap: 8px;
  }
  
  .header-right .rmmm-player-container {
    min-width: 150px;
    margin-left: 10px;
    margin-right: 10px;
  }
  
  /* VOLUME CONTROL ESCONDIDO NO TABLET */
  .rmmm-volume-control {
    
  }
  
  /* TRACK INFO NORMAL NO TABLET */
  .rmmm-track-info {
    max-width: none;
  }
}

/* MOBILE (<768px) - MANTÉM LAYOUT ORIGINAL */
@media (max-width: 767px) {
  .rmmm-player-container {
    min-width: 140px;
    margin-left: 8px;
    margin-right: 8px;
    gap: 6px;
  }
  
  .header-right .rmmm-player-container {
    min-width: 130px;
    margin-left: 6px;
    margin-right: 6px;
  }
  
  /* VOLUME CONTROL ESCONDIDO NO MOBILE */
  .rmmm-volume-control {
    display: none;
  }
  
  /* TRACK INFO NORMAL NO MOBILE */
  .rmmm-track-info {
    max-width: none;
  }
  
  /* MOBILE MUITO PEQUENO (≤480px) */
  @media (max-width: 480px) {
    .rmmm-player-container {
      min-width: 120px;
      margin-left: 5px;
      margin-right: 5px;
    }
  }
}

/* ELEMENTOS COMUNS A TODAS AS RESOLUÇÕES */

/* INFO DA TRACK - MANTÉM NOME DA RÁDIO EM TODAS AS RESOLUÇÕES */
.rmmm-track-info {
  flex: 1;
  overflow: hidden;
  min-width: 0;
}

.rmmm-track-text {
  font-size: 13px;
  font-weight: 500;
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  color: var(--primary);
  line-height: 1.3;
  margin: 0;
}

.rmmm-radio-name {
  font-size: 11px;
  color: var(--primary-medium);
  white-space: nowrap;
  overflow: hidden;
  text-overflow: ellipsis;
  line-height: 1.2;
  margin: 0;
  font-weight: 400;
  /* SEMPRE VISÍVEL */
  display: block !important;
}

/* BOTÃO DE PLAY */
.rmmm-play-btn {
  width: 34px;
  height: 34px;
  min-width: 34px;
  border-radius: 50%;
  background: #E91E63;
  border: none;
  color: white;
  display: flex;
  justify-content: center;
  align-items: center;
  cursor: pointer;
  transition: all 0.2s ease;
  flex-shrink: 0;
  padding: 0;
}

/* STATUS INDICATOR */
.rmmm-status {
  width: 8px;
  height: 8px;
  min-width: 8px;
  border-radius: 50%;
  background-color: var(--primary-medium);
  flex-shrink: 0;
  transition: all 0.3s ease;
}

.rmmm-status.playing {
  background-color: var(--success);
  animation: rmmm-pulse 2s infinite;
}

@keyframes rmmm-pulse {
  0% { opacity: 1; }
  50% { opacity: 0.6; }
  100% { opacity: 1; }
}

/* VOLUME CONTROL - ESCONDIDO POR PADRÃO */
.rmmm-volume-control {
  
}

/* SLIDER DE VOLUME (APENAS VISÍVEL NO DESKTOP) */
.rmmm-volume-slider {
  flex: 1;
  height: 3px;
  -webkit-appearance: none;
  background: var(--primary-low);
  border-radius: 2px;
  outline: none;
  margin: 0;
  padding: 0;
  cursor: pointer;
  min-width: 30px;
}

.rmmm-volume-slider::-webkit-slider-thumb {
  -webkit-appearance: none;
  width: 10px;
  height: 10px;
  border-radius: 50%;
  background: var(--primary);
  cursor: pointer;
  border: 1px solid var(--primary-low);
}

/* RESPONSIVIDADE DO TEXTO */
@media (max-width: 767px) {
  .rmmm-track-text {
    font-size: 12px;
  }
  
  .rmmm-radio-name {
    font-size: 10px;
  }
  
  .rmmm-play-btn {
    width: 32px;
    height: 32px;
  }
  
  .rmmm-play-btn i {
    font-size: 13px;
  }
}

@media (max-width: 480px) {
  .rmmm-track-text {
    font-size: 11px;
  }
  
  .rmmm-radio-name {
    font-size: 9px;
  }
  
  .rmmm-play-btn {
    width: 30px;
    height: 30px;
  }
  
  .rmmm-play-btn i {
    font-size: 12px;
  }
  
  .rmmm-status {
    width: 6px;
    height: 6px;
  }
}

/* GARANTIR QUE O PLAYER NÃO EXPANDA ALÉM DO LIMITE NO DESKTOP */
@media (min-width: 1100px) {
  .d-header .rmmm-player-container {
    flex-shrink: 1;
    overflow: hidden;
  }
}

/* ESPAÇO ENTRE PLAYER E ÍCONES (APLICADO EM TODAS AS RESOLUÇÕES) */
.rmmm-player-container + .header-dropdown-toggle,
.rmmm-player-container + .icon.btn-flat {
  margin-left: 8px !important;
}

/* QUANDO O HEADER ESTIVER COM MUITOS ELEMENTOS NO DESKTOP, ESCONDER VOLUME */
@media (min-width: 1100px) and (max-width: 1300px) {
  .rmmm-volume-control {
    display: none;
  }
}
  `;
  
  // Adiciona CSS apenas se não existir
  if (!document.querySelector('style[data-rmmm-player]')) {
    const style = document.createElement('style');
    style.setAttribute('data-rmmm-player', 'true');
    style.textContent = CSS;
    document.head.appendChild(style);
  }
  
  // ============ CLASSE DO PLAYER COM GERENCIAMENTO DE INSTÂNCIA ============
  let playerInstance = null;
  let playerInitialized = false;
  
  class RadioMMMPlayer {
    constructor() {
      // Se já existe uma instância, retorna ela
      if (playerInstance) {
        return playerInstance;
      }
      
      this.isPlaying = false;
      this.isLoading = false;
      this.volume = 0.7;
      this.currentTrack = "Rádio MMM";
      
      // Armazenar referências aos handlers para remoção posterior
      this.playHandler = () => this.togglePlay();
      this.volumeHandler = (e) => {
        this.volume = parseFloat(e.target.value);
        this.audio.volume = this.volume;
      };
      this.errorHandler = () => this.onError();
      this.playingHandler = () => this.onPlaying();
      this.pauseHandler = () => this.onPause();
      
      // Elementos
      this.container = null;
      this.playBtn = null;
      this.statusIndicator = null;
      this.trackText = null;
      this.volumeSlider = null;
      
      // Configuração do áudio
      this.audio = new Audio();
      this.audio.src = 'https://stream.hospedandosites.com.br/8022/stream';
      this.audio.crossOrigin = 'anonymous';
      this.audio.volume = this.volume;
      
      // Lista de faixas
      this.tracks = [
        "Muito Mais Música",
      ];
      
      playerInstance = this;
      this.init();
    }
    
    init() {
      // Verifica se o player já existe no DOM
      if (document.querySelector('.rmmm-player-container')) {
        this.reconnectToExistingPlayer();
        return;
      }
      
      this.createPlayer();
      this.setupEventListeners();
      this.injectIntoHeader();
      this.addFontAwesome();
      playerInitialized = true;
    }
    
    createPlayer() {
      // Cria container
      this.container = document.createElement('div');
      this.container.className = 'rmmm-player-container';
      this.container.id = 'rmmm-player-container-' + Date.now();
      
      // HTML do player
      this.container.innerHTML = `
        <div class="rmmm-status" id="rmmm-status"></div>
        
        <button class="rmmm-play-btn" id="rmmm-playBtn">
          <i class="fas fa-play"></i>
        </button>
        
        <div class="rmmm-track-info">
          <div class="rmmm-radio-name">Rádio MMM</div>
          <div class="rmmm-track-text" id="rmmm-trackText">${this.currentTrack}</div>
        </div>
        
        <div class="rmmm-volume-control">
          <input type="range" class="rmmm-volume-slider" id="rmmm-volumeSlider" 
                 min="0" max="1" step="0.01" value="${this.volume}">
        </div>
      `;
      
      // Referências aos elementos
      this.playBtn = this.container.querySelector('#rmmm-playBtn');
      this.statusIndicator = this.container.querySelector('#rmmm-status');
      this.trackText = this.container.querySelector('#rmmm-trackText');
      this.volumeSlider = this.container.querySelector('#rmmm-volumeSlider');
    }
    
    reconnectToExistingPlayer() {
      // Reconecta aos elementos existentes
      this.container = document.querySelector('.rmmm-player-container');
      this.playBtn = this.container.querySelector('#rmmm-playBtn');
      this.statusIndicator = this.container.querySelector('#rmmm-status');
      this.trackText = this.container.querySelector('#rmmm-trackText');
      this.volumeSlider = this.container.querySelector('#rmmm-volumeSlider');
      
      // Remove event listeners antigos e adiciona novos
      this.cleanupEventListeners();
      this.setupEventListeners();
      
      // Atualiza estado visual baseado no estado atual do áudio
      if (this.audio) {
        this.isPlaying = !this.audio.paused;
        this.setPlayingState(this.isPlaying);
      }
      
      playerInitialized = true;
    }
    
    cleanupEventListeners() {
      if (this.playBtn) {
        this.playBtn.removeEventListener('click', this.playHandler);
      }
      
      if (this.volumeSlider) {
        this.volumeSlider.removeEventListener('input', this.volumeHandler);
      }
      
      if (this.audio) {
        this.audio.removeEventListener('error', this.errorHandler);
        this.audio.removeEventListener('playing', this.playingHandler);
        this.audio.removeEventListener('pause', this.pauseHandler);
      }
    }
    
    setupEventListeners() {
      // Botão play/pause
      if (this.playBtn) {
        this.playBtn.addEventListener('click', this.playHandler);
      }
      
      // Controle de volume
      if (this.volumeSlider) {
        this.volumeSlider.addEventListener('input', this.volumeHandler);
      }
      
      // Eventos do áudio
      if (this.audio) {
        this.audio.addEventListener('error', this.errorHandler);
        this.audio.addEventListener('playing', this.playingHandler);
        this.audio.addEventListener('pause', this.pauseHandler);
      }
    }
    
    addFontAwesome() {
      if (!document.querySelector('link[href*="font-awesome"]')) {
        const link = document.createElement('link');
        link.rel = 'stylesheet';
        link.href = 'https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css';
        document.head.appendChild(link);
      }
    }
    
    injectIntoHeader() {
      // Se o player já está no DOM, não injeta novamente
      if (document.querySelector('.rmmm-player-container') && document.querySelector('.rmmm-player-container') !== this.container) {
        return;
      }
      
      // Tenta encontrar o elemento header-right
      const headerButtons = document.querySelector('.header-buttons');
      const headerRight = document.querySelector('.header-right');
      
      // Insere no melhor local disponível
      if (headerButtons) {
        headerButtons.insertBefore(this.container, headerButtons.firstChild);
      } else if (headerRight) {
        headerRight.insertBefore(this.container, headerRight.firstChild);
      } else {
        // Se não encontrar, cria um container e insere no header
        const header = document.querySelector('.d-header');
        if (header) {
          const wrapper = document.createElement('div');
          wrapper.className = 'header-right';
          wrapper.appendChild(this.container);
          header.appendChild(wrapper);
        }
      }
    }
    
    togglePlay() {
      if (this.isPlaying) {
        this.pause();
      } else {
        this.play();
      }
    }
    
    async play() {
      try {
        this.setLoading(true);
        await this.audio.play();
        this.isPlaying = true;
        this.setPlayingState(true);
      } catch (error) {
        console.error('Erro ao reproduzir:', error);
        this.setError();
      }
    }
    
    pause() {
      this.audio.pause();
      this.isPlaying = false;
      this.setPlayingState(false);
      if (this.trackText) {
        this.trackText.textContent = "Pausado";
      }
    }
    
    setLoading(isLoading) {
      this.isLoading = isLoading;
      if (isLoading && this.playBtn) {
        this.playBtn.classList.add('loading');
        this.playBtn.innerHTML = '<i class="fas fa-spinner fa-spin"></i>';
        if (this.trackText) {
          this.trackText.textContent = "Conectando...";
        }
      } else if (this.playBtn) {
        this.playBtn.classList.remove('loading');
      }
    }
    
    setPlayingState(isPlaying) {
      if (!this.playBtn || !this.statusIndicator) return;
      
      if (isPlaying) {
        this.playBtn.innerHTML = '<i class="fas fa-pause"></i>';
        this.statusIndicator.classList.add('playing');
        this.updateTrack();
      } else {
        this.playBtn.innerHTML = '<i class="fas fa-play"></i>';
        this.statusIndicator.classList.remove('playing');
      }
    }
    
    setError() {
      this.setLoading(false);
      if (this.playBtn) {
        this.playBtn.innerHTML = '<i class="fas fa-exclamation-triangle"></i>';
      }
      if (this.trackText) {
        this.trackText.textContent = "Erro de conexão";
      }
      if (this.statusIndicator) {
        this.statusIndicator.style.backgroundColor = '#ff3333';
      }
    }
    
    onError() {
      this.setError();
    }
    
    onPlaying() {
      this.setLoading(false);
      this.setPlayingState(true);
    }
    
    onPause() {
      this.setPlayingState(false);
    }
    
    updateTrack() {
      if (this.isPlaying && this.trackText) {
        const randomTrack = this.tracks[Math.floor(Math.random() * this.tracks.length)];
        this.trackText.textContent = randomTrack;
        
        // Atualiza a cada 30 segundos
        setTimeout(() => this.updateTrack(), 30000);
      }
    }
    
    destroy() {
      this.cleanupEventListeners();
      
      if (this.audio) {
        this.audio.pause();
        this.audio.src = '';
      }
      
      if (this.container && this.container.parentNode) {
        this.container.parentNode.removeChild(this.container);
      }
      
      playerInstance = null;
      playerInitialized = false;
    }
  }
  
  // ============ FUNÇÃO DE INICIALIZAÇÃO SEGURA ============
  function initializePlayer() {
    // Verifica múltiplas condições antes de criar
    if (playerInitialized) {
      return;
    }
    
    // Verifica se já existe um player no DOM
    const existingPlayer = document.querySelector('.rmmm-player-container');
    if (existingPlayer && playerInstance) {
      playerInitialized = true;
      return;
    }
    
    // Se não há instância, cria uma nova
    if (!playerInstance) {
      new RadioMMMPlayer();
    } else {
      // Se há instância mas o player foi removido do DOM, reconecta
      if (!existingPlayer) {
        playerInstance.createPlayer();
        playerInstance.injectIntoHeader();
        playerInstance.setupEventListeners();
      }
      playerInitialized = true;
    }
  }
  
  // ============ INICIALIZA O PLAYER ============
  // Aguarda o DOM carregar completamente
  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => {
      setTimeout(initializePlayer, 100);
    });
  } else {
    setTimeout(initializePlayer, 100);
  }
  
  // ============ GERENCIAMENTO PARA SPAs ============
  // Sistema de debounce para evitar múltiplas execuções
  let pageChangeTimeout = null;
  
  api.onPageChange(() => {
    // Limpa timeout anterior
    if (pageChangeTimeout) {
      clearTimeout(pageChangeTimeout);
    }
    
    // Aguarda 300ms para o DOM atualizar
    pageChangeTimeout = setTimeout(() => {
      // Verifica se o player foi removido do DOM
      const playerExists = document.querySelector('.rmmm-player-container');
      
      if (!playerExists && playerInitialized) {
        // Player foi removido, recria
        playerInitialized = false;
        initializePlayer();
      } else if (playerExists && !playerInitialized) {
        // Player existe mas não está inicializado, reconecta
        initializePlayer();
      } else if (playerExists && playerInstance) {
        // Player existe e está inicializado, verifica se precisa reconectar
        if (!playerInstance.container || !playerInstance.container.parentNode) {
          playerInstance.reconnectToExistingPlayer();
        }
      }
    }, 300);
  });
  
  // Limpeza quando a página for descarregada
  window.addEventListener('beforeunload', () => {
    if (playerInstance) {
      playerInstance.destroy();
    }
  });
});