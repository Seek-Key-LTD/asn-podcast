import type { MediaPlayerInstance } from '@vidstack/react'
import type { Episode } from '@/types/podcast'
import { Store } from '@tanstack/store'

export interface PlayerStoreState {
  currentEpisode: Episode | null
  isPlaying: boolean
  isSourceChanging: boolean
  selectionSource: 'default' | 'user' | null
  isTranscriptOpen: boolean
  playRequestId: number
}

let playerStore: Store<PlayerStoreState> | null = null
let activePlayer: MediaPlayerInstance | null = null

export function registerPlayerInstance(instance: MediaPlayerInstance | null): void {
  activePlayer = instance
}

function createPlayerStore(): Store<PlayerStoreState> {
  return new Store<PlayerStoreState>({
    currentEpisode: null,
    isPlaying: false,
    isSourceChanging: false,
    selectionSource: null,
    isTranscriptOpen: false,
    playRequestId: 0,
  })
}

export function toggleTranscript(): void {
  const store = getPlayerStore()
  store.setState(state => ({ ...state, isTranscriptOpen: !state.isTranscriptOpen }))
}

export function setTranscriptOpen(isTranscriptOpen: boolean): void {
  const store = getPlayerStore()
  store.setState(state => ({ ...state, isTranscriptOpen }))
}

export function initPlayerStore(): Store<PlayerStoreState> {
  if (!playerStore) {
    playerStore = createPlayerStore()
  }
  return playerStore
}

export function getPlayerStore(): Store<PlayerStoreState> {
  if (!playerStore) {
    throw new Error('Player store has not been initialized')
  }
  return playerStore
}

export function setCurrentEpisode(episode: Episode): void {
  const store = getPlayerStore()
  const isSame = store.state.currentEpisode?.id === episode.id
  store.setState(state => ({
    ...state,
    currentEpisode: episode,
    isPlaying: true,
    isSourceChanging: !isSame,
    selectionSource: 'user',
    playRequestId: state.playRequestId + 1,
  }))
  if (isSame && activePlayer) {
    void activePlayer.play().catch(() => {})
  }
}

export function setDefaultEpisode(episode: Episode): void {
  const store = getPlayerStore()
  store.setState((state) => {
    const canSetDefault = !state.currentEpisode
    if (!canSetDefault) {
      return state
    }

    return {
      ...state,
      currentEpisode: episode,
      isPlaying: false,
      isSourceChanging: false,
      selectionSource: 'default',
    }
  })
}

export function clearPlayerEpisode(): void {
  const store = getPlayerStore()
  if (activePlayer && !activePlayer.paused) {
    void activePlayer.pause().catch(() => {})
  }
  store.setState(() => ({
    currentEpisode: null,
    isPlaying: false,
    isSourceChanging: false,
    selectionSource: null,
    isTranscriptOpen: false,
    playRequestId: 0,
  }))
}

export function setIsPlaying(isPlaying: boolean): void {
  const store = getPlayerStore()
  store.setState(state => ({
    ...state,
    isPlaying,
    selectionSource: isPlaying ? 'user' : state.selectionSource,
  }))
}

export function setIsSourceChanging(isSourceChanging: boolean): void {
  const store = getPlayerStore()
  store.setState(state => ({ ...state, isSourceChanging }))
}

export function play(): void {
  const store = getPlayerStore()
  store.setState(state => ({
    ...state,
    isPlaying: true,
    selectionSource: 'user',
    playRequestId: state.playRequestId + 1,
  }))
  if (activePlayer) {
    void activePlayer.play().catch(() => {})
  }
}

export function pause(): void {
  const store = getPlayerStore()
  store.setState(state => ({ ...state, isPlaying: false, isSourceChanging: false }))
  if (activePlayer && !activePlayer.paused) {
    void activePlayer.pause().catch(() => {})
  }
}
