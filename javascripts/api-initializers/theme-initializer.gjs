import { apiInitializer } from "discourse/lib/api";

export default apiInitializer("0.8", (api) => {
  
  const currentUser = api.getCurrentUser();
  
  // Se não houver usuário (visitante), encerra a execução
  if (!currentUser) {
    return;
  }
  
  if (!document.querySelector('style[data-rmmm-player]')) {
    const style = document.createElement('style');
    style.setAttribute('data-rmmm-player', 'true');
    style.textContent = CSS; // Certifique-se de que a variável CSS está definida
    document.head.appendChild(style);
  }
  
  // ============ CLASSE DO PLAYER COM GERENCIAMENTO DE INSTÂNCIA ============
  let playerInstance = null;
  
  class RadioMMMPlayer {
    constructor() {
      // Se já existe uma instância, retorna ela
      if (playerInstance) {
        return playerInstance;
      }
      
      this.isPlaying = false;
      this.isLoading = false;
      this.volume = 0.7;
      this.currentTrack = "AO VIVO";
      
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
      this.audio.src = '//stream.hospedandosites.com.br/8022/stream';
      this.audio.crossOrigin = 'anonymous';
      this.audio.volume = this.volume;
      
      // Lista de faixas
      this.tracks = [
        "Tocando",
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
        link.href = '//cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css';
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