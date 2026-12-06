import { CommonModule } from '@angular/common';
import { Component, EventEmitter, Input, Output } from '@angular/core';
import { TimelineEvent } from '../models';
@Component({selector: 'app-event-console', standalone: true, imports: [CommonModule], template: `
  <aside *ngIf="visible" class="console"><header><b>LIVE EVENT STREAM</b><span>{{status}}</span><button type="button" (click)="visibleChange.emit(false)">×</button></header>
  <p *ngIf="!events.length">Waiting for order events…</p>
  <article *ngFor="let event of events"><small>{{event.at}} · {{event.service}}</small><strong>{{event.name}}</strong><span>{{event.detail}}</span></article></aside>`,
  styles: [`.console{position:fixed;right:24px;bottom:24px;z-index:100;width:min(390px,90vw);max-height:50vh;overflow:auto;background:#121212;color:white;border:1px solid #555;padding:18px;box-shadow:0 10px 40px #0008;font:13px sans-serif}.console header{display:flex;justify-content:space-between;align-items:center;gap:12px}.console button{background:none;border:0;color:white;font-size:24px;cursor:pointer}.console article{display:grid;gap:5px;padding:12px 0;border-top:1px solid #333}.console small{color:#aaa}.console strong{color:#ff4343}`]})
export class EventConsoleComponent { @Input() events: TimelineEvent[] = []; @Input() status = ''; @Input() visible = false; @Output() visibleChange = new EventEmitter<boolean>(); }
