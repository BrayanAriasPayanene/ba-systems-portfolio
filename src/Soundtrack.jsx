import React,{useRef,useState,useEffect} from 'react';
const source='https://pixabay.com/music/corporate-abstract-technology-210999/';
export default function Soundtrack({lang}){
 const audio=useRef(null); const [playing,setPlaying]=useState(false),[volume,setVolume]=useState(15),[expanded,setExpanded]=useState(false),[error,setError]=useState(false);
 const t=(es,en)=>lang?en:es;
 useEffect(()=>{if(audio.current)audio.current.volume=volume/100},[volume]);
 async function toggle(){const a=audio.current;if(!a)return;if(!a.paused){a.pause();return}setError(false);try{await a.play()}catch{setError(true);setExpanded(true)}}
 return <aside className="soundtrack" aria-label={t('Música ambiental','Background music')}>
 <audio ref={audio} src={`${import.meta.env.BASE_URL}audio/abstract-technology.mp3`} preload="none" loop onPlay={()=>setPlaying(true)} onPause={()=>setPlaying(false)} onError={()=>{setPlaying(false);setError(true)}}/>
 <div className="sound-row"><button className="sound-play" onClick={toggle} aria-label={playing?t('Pausar música','Pause music'):t('Reproducir música','Play music')}>{playing?'Ⅱ':'▶'}</button><div className="sound-title"><strong>Abstract Technology</strong><small>penguinmusic · BA Soundtrack</small></div><div className={'sound-wave '+(playing?'playing':'')} aria-hidden="true">{[0,1,2,3,4].map(i=><i key={i} style={{animationDelay:`${i*-.13}s`}}/>)}</div><button className="sound-expand" onClick={()=>setExpanded(v=>!v)} aria-expanded={expanded} aria-label={t('Opciones de audio','Audio options')}>{expanded?'−':'+'}</button></div>
 {expanded&&<div className="sound-options"><label>{t('Volumen','Volume')} <span>{volume}%</span><input type="range" min="0" max="100" value={volume} onChange={e=>setVolume(Number(e.target.value))}/></label><a href={source} target="_blank" rel="noreferrer">{t('Música de penguinmusic en Pixabay','Music by penguinmusic on Pixabay')} ↗</a></div>}
 {error&&<p role="status">{t('Audio no disponible. Descarga la pista y guárdala en public/audio/abstract-technology.mp3.','Audio unavailable. Download the track and save it in public/audio/abstract-technology.mp3.')} <a href={source} target="_blank" rel="noreferrer">Pixabay ↗</a></p>}
 </aside>
}
