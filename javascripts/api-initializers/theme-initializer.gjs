import { apiInitializer } from "discourse/lib/api";

export default apiInitializer("0.8", (api) => {
  if (!document.querySelector('style[data-rmmm-player]')) {
    const style = document.createElement('style');
    style.setAttribute('data-rmmm-player', 'true');
    style.textContent = CSS;
    document.head.appendChild(style);
  }

  let playerInstance = null;
  let playerInitialized = false;

  class RadioMMMPlayer {
    constructor() {
      if (playerInstance) {
        return playerInstance;
      }

      this.isPlaying = false;
      this.isLoading = false;
      this.volume = 0.7;
      this.currentTrack = "AO VIVO";

      this.playHandler = () => this.togglePlay();
      this.volumeHandler = (e) => {
        this.volume = parseFloat(e.target.value);
        this.audio.volume = this.volume;
      };
      this.errorHandler = () => this.onError();
      this.playingHandler = () => this.onPlaying();
      this.pauseHandler = () => this.onPause();

      this.container = null;
      this.playBtn = null;
      this.statusIndicator = null;
      this.trackText = null;
      this.volumeSlider = null;

      this.streamUrl = 'https://stream.hospedandosites.com.br/8022/stream';
      this.audio = new Audio();
      this.audio.preload = 'none';
      this.audio.crossOrigin = 'anonymous';
      this.audio.volume = this.volume;

      this.tracks = [
        "Tocando",
      ];

      playerInstance = this;
      this.init();
    }

    init() {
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
      this.container = document.createElement('div');
      this.container.className = 'rmmm-player-container';
      this.container.id = 'rmmm-player-container-' + Date.now();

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

      this.playBtn = this.container.querySelector('#rmmm-playBtn');
      this.statusIndicator = this.container.querySelector('#rmmm-status');
      this.trackText = this.container.querySelector('#rmmm-trackText');
      this.volumeSlider = this.container.querySelector('#rmmm-volumeSlider');
    }

    reconnectToExistingPlayer() {
      this.container = document.querySelector('.rmmm-player-container');
      this.playBtn = this.container.querySelector('#rmmm-playBtn');
      this.statusIndicator = this.container.querySelector('#rmmm-status');
      this.trackText = this.container.querySelector('#rmmm-trackText');
      this.volumeSlider = this.container.querySelector('#rmmm-volumeSlider');

      this.cleanupEventListeners();
      this.setupEventListeners();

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
      if (this.playBtn) {
        this.playBtn.addEventListener('click', this.playHandler);
      }
      if (this.volumeSlider) {
        this.volumeSlider.addEventListener('input', this.volumeHandler);
      }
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
      if (document.querySelector('.rmmm-player-container') && document.querySelector('.rmmm-player-container') !== this.container) {
        return;
      }

      const headerButtons = document.querySelector('.header-buttons');
      const headerRight = document.querySelector('.header-right');

      if (headerButtons) {
        headerButtons.insertBefore(this.container, headerButtons.firstChild);
      } else if (headerRight) {
        headerRight.insertBefore(this.container, headerRight.firstChild);
      } else {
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

        if (!this.audio.src || this.audio.src === '' || this.audio.src === window.location.href) {
          this.audio.src = this.streamUrl;
          this.audio.load();
        }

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
      this.audio.removeAttribute('src');
      this.audio.src = '';
      this.audio.load();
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
        setTimeout(() => this.updateTrack(), 30000);
      }
    }

    destroy() {
      this.cleanupEventListeners();

      if (this.audio) {
        this.audio.pause();
        this.audio.removeAttribute('src');
        this.audio.src = '';
        this.audio.load();
      }

      if (this.container && this.container.parentNode) {
        this.container.parentNode.removeChild(this.container);
      }

      playerInstance = null;
      playerInitialized = false;
    }
  }

  function initializePlayer() {
    if (!api.getCurrentUser()) {
      return;
    }

    if (playerInitialized) {
      return;
    }

    const existingPlayer = document.querySelector('.rmmm-player-container');
    if (existingPlayer && playerInstance) {
      playerInitialized = true;
      return;
    }

    if (!playerInstance) {
      new RadioMMMPlayer();
    } else {
      if (!existingPlayer) {
        playerInstance.createPlayer();
        playerInstance.injectIntoHeader();
        playerInstance.setupEventListeners();
      }
      playerInitialized = true;
    }
  }

  if (document.readyState === 'loading') {
    document.addEventListener('DOMContentLoaded', () => {
      setTimeout(initializePlayer, 100);
    });
  } else {
    setTimeout(initializePlayer, 100);
  }

  let pageChangeTimeout = null;

  api.onPageChange(() => {
    if (pageChangeTimeout) {
      clearTimeout(pageChangeTimeout);
    }

    pageChangeTimeout = setTimeout(() => {
      if (!api.getCurrentUser()) {
        return;
      }

      const playerExists = document.querySelector('.rmmm-player-container');

      if (!playerExists && playerInitialized) {
        playerInitialized = false;
        initializePlayer();
      } else if (playerExists && !playerInitialized) {
        initializePlayer();
      } else if (playerExists && playerInstance) {
        if (!playerInstance.container || !playerInstance.container.parentNode) {
          playerInstance.reconnectToExistingPlayer();
        }
      }
    }, 300);
  });

  window.addEventListener('beforeunload', () => {
    if (playerInstance) {
      playerInstance.destroy();
    }
  });
});