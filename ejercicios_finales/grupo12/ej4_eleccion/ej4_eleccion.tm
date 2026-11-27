* Compilación a código TM
* Archivo: ej4_eleccion.tm
* Variables (st_lookup): voto->0(gp), c1->1(gp), c2->2(gp), c3->3(gp), c4->4(gp), total->5(gp)
* Standard prelude:
  0:  LD    6,0(0)          	load maxaddress from location 0
  1:  ST    0,0(0)          	clear location 0
* End of standard prelude.
* -> assign: c1
  2:  LDC   0,0(0)          	load const 0
  3:  ST    0,1(5)          	assign: store value in c1
* <- assign
* -> assign: c2
  4:  LDC   0,0(0)          	load const 0
  5:  ST    0,2(5)          	assign: store value in c2
* <- assign
* -> assign: c3
  6:  LDC   0,0(0)          	load const 0
  7:  ST    0,3(5)          	assign: store value in c3
* <- assign
* -> assign: c4
  8:  LDC   0,0(0)          	load const 0
  9:  ST    0,4(5)          	assign: store value in c4
* <- assign
* -> assign: total
 10:  LDC   0,0(0)          	load const 0
 11:  ST    0,5(5)          	assign: store value in total
* <- assign
* -> write: cout
* write string "Ingrese el voto (1..4 para candidato, 0 para terminar):"
 12:  LDC   0,73(0)         	char 'I'
 13:  OUTC  0,0,0           	write char
 14:  LDC   0,110(0)        	char 'n'
 15:  OUTC  0,0,0           	write char
 16:  LDC   0,103(0)        	char 'g'
 17:  OUTC  0,0,0           	write char
 18:  LDC   0,114(0)        	char 'r'
 19:  OUTC  0,0,0           	write char
 20:  LDC   0,101(0)        	char 'e'
 21:  OUTC  0,0,0           	write char
 22:  LDC   0,115(0)        	char 's'
 23:  OUTC  0,0,0           	write char
 24:  LDC   0,101(0)        	char 'e'
 25:  OUTC  0,0,0           	write char
 26:  LDC   0,32(0)         	char ' '
 27:  OUTC  0,0,0           	write char
 28:  LDC   0,101(0)        	char 'e'
 29:  OUTC  0,0,0           	write char
 30:  LDC   0,108(0)        	char 'l'
 31:  OUTC  0,0,0           	write char
 32:  LDC   0,32(0)         	char ' '
 33:  OUTC  0,0,0           	write char
 34:  LDC   0,118(0)        	char 'v'
 35:  OUTC  0,0,0           	write char
 36:  LDC   0,111(0)        	char 'o'
 37:  OUTC  0,0,0           	write char
 38:  LDC   0,116(0)        	char 't'
 39:  OUTC  0,0,0           	write char
 40:  LDC   0,111(0)        	char 'o'
 41:  OUTC  0,0,0           	write char
 42:  LDC   0,32(0)         	char ' '
 43:  OUTC  0,0,0           	write char
 44:  LDC   0,40(0)         	char '('
 45:  OUTC  0,0,0           	write char
 46:  LDC   0,49(0)         	char '1'
 47:  OUTC  0,0,0           	write char
 48:  LDC   0,46(0)         	char '.'
 49:  OUTC  0,0,0           	write char
 50:  LDC   0,46(0)         	char '.'
 51:  OUTC  0,0,0           	write char
 52:  LDC   0,52(0)         	char '4'
 53:  OUTC  0,0,0           	write char
 54:  LDC   0,32(0)         	char ' '
 55:  OUTC  0,0,0           	write char
 56:  LDC   0,112(0)        	char 'p'
 57:  OUTC  0,0,0           	write char
 58:  LDC   0,97(0)         	char 'a'
 59:  OUTC  0,0,0           	write char
 60:  LDC   0,114(0)        	char 'r'
 61:  OUTC  0,0,0           	write char
 62:  LDC   0,97(0)         	char 'a'
 63:  OUTC  0,0,0           	write char
 64:  LDC   0,32(0)         	char ' '
 65:  OUTC  0,0,0           	write char
 66:  LDC   0,99(0)         	char 'c'
 67:  OUTC  0,0,0           	write char
 68:  LDC   0,97(0)         	char 'a'
 69:  OUTC  0,0,0           	write char
 70:  LDC   0,110(0)        	char 'n'
 71:  OUTC  0,0,0           	write char
 72:  LDC   0,100(0)        	char 'd'
 73:  OUTC  0,0,0           	write char
 74:  LDC   0,105(0)        	char 'i'
 75:  OUTC  0,0,0           	write char
 76:  LDC   0,100(0)        	char 'd'
 77:  OUTC  0,0,0           	write char
 78:  LDC   0,97(0)         	char 'a'
 79:  OUTC  0,0,0           	write char
 80:  LDC   0,116(0)        	char 't'
 81:  OUTC  0,0,0           	write char
 82:  LDC   0,111(0)        	char 'o'
 83:  OUTC  0,0,0           	write char
 84:  LDC   0,44(0)         	char ','
 85:  OUTC  0,0,0           	write char
 86:  LDC   0,32(0)         	char ' '
 87:  OUTC  0,0,0           	write char
 88:  LDC   0,48(0)         	char '0'
 89:  OUTC  0,0,0           	write char
 90:  LDC   0,32(0)         	char ' '
 91:  OUTC  0,0,0           	write char
 92:  LDC   0,112(0)        	char 'p'
 93:  OUTC  0,0,0           	write char
 94:  LDC   0,97(0)         	char 'a'
 95:  OUTC  0,0,0           	write char
 96:  LDC   0,114(0)        	char 'r'
 97:  OUTC  0,0,0           	write char
 98:  LDC   0,97(0)         	char 'a'
 99:  OUTC  0,0,0           	write char
100:  LDC   0,32(0)         	char ' '
101:  OUTC  0,0,0           	write char
102:  LDC   0,116(0)        	char 't'
103:  OUTC  0,0,0           	write char
104:  LDC   0,101(0)        	char 'e'
105:  OUTC  0,0,0           	write char
106:  LDC   0,114(0)        	char 'r'
107:  OUTC  0,0,0           	write char
108:  LDC   0,109(0)        	char 'm'
109:  OUTC  0,0,0           	write char
110:  LDC   0,105(0)        	char 'i'
111:  OUTC  0,0,0           	write char
112:  LDC   0,110(0)        	char 'n'
113:  OUTC  0,0,0           	write char
114:  LDC   0,97(0)         	char 'a'
115:  OUTC  0,0,0           	write char
116:  LDC   0,114(0)        	char 'r'
117:  OUTC  0,0,0           	write char
118:  LDC   0,41(0)         	char ')'
119:  OUTC  0,0,0           	write char
120:  LDC   0,58(0)         	char ':'
121:  OUTC  0,0,0           	write char
122:  LDC   0,10(0)         	write: salto de línea
123:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> voto
124:  IN    0,0,0           	read int value
125:  ST    0,0(5)          	read: store value in voto
* <- read
* -> while
* while: evaluar condición
* -> Op !=
126:  LD    0,0(5)          	load id value: voto
127:  ST    0,0(6)          	op: push left
128:  LDC   0,0(0)          	load const 0
129:  LD    1,0(6)          	op: load left
130:  SUB   0,1,0           	op !=
131:  JNE   0,2(7)          	br if true
132:  LDC   0,0(0)          	false case
133:  LDA   7,1(7)          	unconditional jmp
134:  LDC   0,1(0)          	true case
* <- Op !=
135:  JEQ   0,183(7)        	while: false -> jmp to end
* while: jump to end belongs here
* -> if
* -> Op ==
136:  LD    0,0(5)          	load id value: voto
137:  ST    0,0(6)          	op: push left
138:  LDC   0,1(0)          	load const 1
139:  LD    1,0(6)          	op: load left
140:  SUB   0,1,0           	op ==
141:  JEQ   0,2(7)          	br if true
142:  LDC   0,0(0)          	false case
143:  LDA   7,1(7)          	unconditional jmp
144:  LDC   0,1(0)          	true case
* <- Op ==
145:  JEQ   0,7(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: c1
* -> Op +
146:  LD    0,1(5)          	load id value: c1
147:  ST    0,0(6)          	op: push left
148:  LDC   0,1(0)          	load const 1
149:  LD    1,0(6)          	op: load left
150:  ADD   0,1,0           	op +
* <- Op +
151:  ST    0,1(5)          	assign: store value in c1
* <- assign
152:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> if
* -> Op ==
153:  LD    0,0(5)          	load id value: voto
154:  ST    0,0(6)          	op: push left
155:  LDC   0,2(0)          	load const 2
156:  LD    1,0(6)          	op: load left
157:  SUB   0,1,0           	op ==
158:  JEQ   0,2(7)          	br if true
159:  LDC   0,0(0)          	false case
160:  LDA   7,1(7)          	unconditional jmp
161:  LDC   0,1(0)          	true case
* <- Op ==
162:  JEQ   0,7(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: c2
* -> Op +
163:  LD    0,2(5)          	load id value: c2
164:  ST    0,0(6)          	op: push left
165:  LDC   0,1(0)          	load const 1
166:  LD    1,0(6)          	op: load left
167:  ADD   0,1,0           	op +
* <- Op +
168:  ST    0,2(5)          	assign: store value in c2
* <- assign
169:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> if
* -> Op ==
170:  LD    0,0(5)          	load id value: voto
171:  ST    0,0(6)          	op: push left
172:  LDC   0,3(0)          	load const 3
173:  LD    1,0(6)          	op: load left
174:  SUB   0,1,0           	op ==
175:  JEQ   0,2(7)          	br if true
176:  LDC   0,0(0)          	false case
177:  LDA   7,1(7)          	unconditional jmp
178:  LDC   0,1(0)          	true case
* <- Op ==
179:  JEQ   0,7(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: c3
* -> Op +
180:  LD    0,3(5)          	load id value: c3
181:  ST    0,0(6)          	op: push left
182:  LDC   0,1(0)          	load const 1
183:  LD    1,0(6)          	op: load left
184:  ADD   0,1,0           	op +
* <- Op +
185:  ST    0,3(5)          	assign: store value in c3
* <- assign
186:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> if
* -> Op ==
187:  LD    0,0(5)          	load id value: voto
188:  ST    0,0(6)          	op: push left
189:  LDC   0,4(0)          	load const 4
190:  LD    1,0(6)          	op: load left
191:  SUB   0,1,0           	op ==
192:  JEQ   0,2(7)          	br if true
193:  LDC   0,0(0)          	false case
194:  LDA   7,1(7)          	unconditional jmp
195:  LDC   0,1(0)          	true case
* <- Op ==
196:  JEQ   0,7(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: c4
* -> Op +
197:  LD    0,4(5)          	load id value: c4
198:  ST    0,0(6)          	op: push left
199:  LDC   0,1(0)          	load const 1
200:  LD    1,0(6)          	op: load left
201:  ADD   0,1,0           	op +
* <- Op +
202:  ST    0,4(5)          	assign: store value in c4
* <- assign
203:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> assign: total
* -> Op +
204:  LD    0,5(5)          	load id value: total
205:  ST    0,0(6)          	op: push left
206:  LDC   0,1(0)          	load const 1
207:  LD    1,0(6)          	op: load left
208:  ADD   0,1,0           	op +
* <- Op +
209:  ST    0,5(5)          	assign: store value in total
* <- assign
* -> write: cout
* write string "Ingrese el siguiente voto (1..4, o 0 para terminar):"
210:  LDC   0,73(0)         	char 'I'
211:  OUTC  0,0,0           	write char
212:  LDC   0,110(0)        	char 'n'
213:  OUTC  0,0,0           	write char
214:  LDC   0,103(0)        	char 'g'
215:  OUTC  0,0,0           	write char
216:  LDC   0,114(0)        	char 'r'
217:  OUTC  0,0,0           	write char
218:  LDC   0,101(0)        	char 'e'
219:  OUTC  0,0,0           	write char
220:  LDC   0,115(0)        	char 's'
221:  OUTC  0,0,0           	write char
222:  LDC   0,101(0)        	char 'e'
223:  OUTC  0,0,0           	write char
224:  LDC   0,32(0)         	char ' '
225:  OUTC  0,0,0           	write char
226:  LDC   0,101(0)        	char 'e'
227:  OUTC  0,0,0           	write char
228:  LDC   0,108(0)        	char 'l'
229:  OUTC  0,0,0           	write char
230:  LDC   0,32(0)         	char ' '
231:  OUTC  0,0,0           	write char
232:  LDC   0,115(0)        	char 's'
233:  OUTC  0,0,0           	write char
234:  LDC   0,105(0)        	char 'i'
235:  OUTC  0,0,0           	write char
236:  LDC   0,103(0)        	char 'g'
237:  OUTC  0,0,0           	write char
238:  LDC   0,117(0)        	char 'u'
239:  OUTC  0,0,0           	write char
240:  LDC   0,105(0)        	char 'i'
241:  OUTC  0,0,0           	write char
242:  LDC   0,101(0)        	char 'e'
243:  OUTC  0,0,0           	write char
244:  LDC   0,110(0)        	char 'n'
245:  OUTC  0,0,0           	write char
246:  LDC   0,116(0)        	char 't'
247:  OUTC  0,0,0           	write char
248:  LDC   0,101(0)        	char 'e'
249:  OUTC  0,0,0           	write char
250:  LDC   0,32(0)         	char ' '
251:  OUTC  0,0,0           	write char
252:  LDC   0,118(0)        	char 'v'
253:  OUTC  0,0,0           	write char
254:  LDC   0,111(0)        	char 'o'
255:  OUTC  0,0,0           	write char
256:  LDC   0,116(0)        	char 't'
257:  OUTC  0,0,0           	write char
258:  LDC   0,111(0)        	char 'o'
259:  OUTC  0,0,0           	write char
260:  LDC   0,32(0)         	char ' '
261:  OUTC  0,0,0           	write char
262:  LDC   0,40(0)         	char '('
263:  OUTC  0,0,0           	write char
264:  LDC   0,49(0)         	char '1'
265:  OUTC  0,0,0           	write char
266:  LDC   0,46(0)         	char '.'
267:  OUTC  0,0,0           	write char
268:  LDC   0,46(0)         	char '.'
269:  OUTC  0,0,0           	write char
270:  LDC   0,52(0)         	char '4'
271:  OUTC  0,0,0           	write char
272:  LDC   0,44(0)         	char ','
273:  OUTC  0,0,0           	write char
274:  LDC   0,32(0)         	char ' '
275:  OUTC  0,0,0           	write char
276:  LDC   0,111(0)        	char 'o'
277:  OUTC  0,0,0           	write char
278:  LDC   0,32(0)         	char ' '
279:  OUTC  0,0,0           	write char
280:  LDC   0,48(0)         	char '0'
281:  OUTC  0,0,0           	write char
282:  LDC   0,32(0)         	char ' '
283:  OUTC  0,0,0           	write char
284:  LDC   0,112(0)        	char 'p'
285:  OUTC  0,0,0           	write char
286:  LDC   0,97(0)         	char 'a'
287:  OUTC  0,0,0           	write char
288:  LDC   0,114(0)        	char 'r'
289:  OUTC  0,0,0           	write char
290:  LDC   0,97(0)         	char 'a'
291:  OUTC  0,0,0           	write char
292:  LDC   0,32(0)         	char ' '
293:  OUTC  0,0,0           	write char
294:  LDC   0,116(0)        	char 't'
295:  OUTC  0,0,0           	write char
296:  LDC   0,101(0)        	char 'e'
297:  OUTC  0,0,0           	write char
298:  LDC   0,114(0)        	char 'r'
299:  OUTC  0,0,0           	write char
300:  LDC   0,109(0)        	char 'm'
301:  OUTC  0,0,0           	write char
302:  LDC   0,105(0)        	char 'i'
303:  OUTC  0,0,0           	write char
304:  LDC   0,110(0)        	char 'n'
305:  OUTC  0,0,0           	write char
306:  LDC   0,97(0)         	char 'a'
307:  OUTC  0,0,0           	write char
308:  LDC   0,114(0)        	char 'r'
309:  OUTC  0,0,0           	write char
310:  LDC   0,41(0)         	char ')'
311:  OUTC  0,0,0           	write char
312:  LDC   0,58(0)         	char ':'
313:  OUTC  0,0,0           	write char
314:  LDC   0,10(0)         	write: salto de línea
315:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> voto
316:  IN    0,0,0           	read int value
317:  ST    0,0(5)          	read: store value in voto
* <- read
318:  LDA   7,-193(7)       	while: jmp back to condition
* <- while
* -> write: cout
* write string "--- Resultados de la eleccion ---"
319:  LDC   0,45(0)         	char '-'
320:  OUTC  0,0,0           	write char
321:  LDC   0,45(0)         	char '-'
322:  OUTC  0,0,0           	write char
323:  LDC   0,45(0)         	char '-'
324:  OUTC  0,0,0           	write char
325:  LDC   0,32(0)         	char ' '
326:  OUTC  0,0,0           	write char
327:  LDC   0,82(0)         	char 'R'
328:  OUTC  0,0,0           	write char
329:  LDC   0,101(0)        	char 'e'
330:  OUTC  0,0,0           	write char
331:  LDC   0,115(0)        	char 's'
332:  OUTC  0,0,0           	write char
333:  LDC   0,117(0)        	char 'u'
334:  OUTC  0,0,0           	write char
335:  LDC   0,108(0)        	char 'l'
336:  OUTC  0,0,0           	write char
337:  LDC   0,116(0)        	char 't'
338:  OUTC  0,0,0           	write char
339:  LDC   0,97(0)         	char 'a'
340:  OUTC  0,0,0           	write char
341:  LDC   0,100(0)        	char 'd'
342:  OUTC  0,0,0           	write char
343:  LDC   0,111(0)        	char 'o'
344:  OUTC  0,0,0           	write char
345:  LDC   0,115(0)        	char 's'
346:  OUTC  0,0,0           	write char
347:  LDC   0,32(0)         	char ' '
348:  OUTC  0,0,0           	write char
349:  LDC   0,100(0)        	char 'd'
350:  OUTC  0,0,0           	write char
351:  LDC   0,101(0)        	char 'e'
352:  OUTC  0,0,0           	write char
353:  LDC   0,32(0)         	char ' '
354:  OUTC  0,0,0           	write char
355:  LDC   0,108(0)        	char 'l'
356:  OUTC  0,0,0           	write char
357:  LDC   0,97(0)         	char 'a'
358:  OUTC  0,0,0           	write char
359:  LDC   0,32(0)         	char ' '
360:  OUTC  0,0,0           	write char
361:  LDC   0,101(0)        	char 'e'
362:  OUTC  0,0,0           	write char
363:  LDC   0,108(0)        	char 'l'
364:  OUTC  0,0,0           	write char
365:  LDC   0,101(0)        	char 'e'
366:  OUTC  0,0,0           	write char
367:  LDC   0,99(0)         	char 'c'
368:  OUTC  0,0,0           	write char
369:  LDC   0,99(0)         	char 'c'
370:  OUTC  0,0,0           	write char
371:  LDC   0,105(0)        	char 'i'
372:  OUTC  0,0,0           	write char
373:  LDC   0,111(0)        	char 'o'
374:  OUTC  0,0,0           	write char
375:  LDC   0,110(0)        	char 'n'
376:  OUTC  0,0,0           	write char
377:  LDC   0,32(0)         	char ' '
378:  OUTC  0,0,0           	write char
379:  LDC   0,45(0)         	char '-'
380:  OUTC  0,0,0           	write char
381:  LDC   0,45(0)         	char '-'
382:  OUTC  0,0,0           	write char
383:  LDC   0,45(0)         	char '-'
384:  OUTC  0,0,0           	write char
385:  LDC   0,10(0)         	write: salto de línea
386:  OUTC  0,0,0           	write: '\n'
* <- write
* -> if
* -> Op >
387:  LD    0,5(5)          	load id value: total
388:  ST    0,0(6)          	op: push left
389:  LDC   0,0(0)          	load const 0
390:  LD    1,0(6)          	op: load left
391:  SUB   0,1,0           	op >
392:  JGT   0,2(7)          	br if true
393:  LDC   0,0(0)          	false case
394:  LDA   7,1(7)          	unconditional jmp
395:  LDC   0,1(0)          	true case
* <- Op >
396:  JEQ   0,257(7)        	if: jmp to else
* if: jump to else belongs here
* -> write: cout
* write string "Candidato 1: "
397:  LDC   0,67(0)         	char 'C'
398:  OUTC  0,0,0           	write char
399:  LDC   0,97(0)         	char 'a'
400:  OUTC  0,0,0           	write char
401:  LDC   0,110(0)        	char 'n'
402:  OUTC  0,0,0           	write char
403:  LDC   0,100(0)        	char 'd'
404:  OUTC  0,0,0           	write char
405:  LDC   0,105(0)        	char 'i'
406:  OUTC  0,0,0           	write char
407:  LDC   0,100(0)        	char 'd'
408:  OUTC  0,0,0           	write char
409:  LDC   0,97(0)         	char 'a'
410:  OUTC  0,0,0           	write char
411:  LDC   0,116(0)        	char 't'
412:  OUTC  0,0,0           	write char
413:  LDC   0,111(0)        	char 'o'
414:  OUTC  0,0,0           	write char
415:  LDC   0,32(0)         	char ' '
416:  OUTC  0,0,0           	write char
417:  LDC   0,49(0)         	char '1'
418:  OUTC  0,0,0           	write char
419:  LDC   0,58(0)         	char ':'
420:  OUTC  0,0,0           	write char
421:  LDC   0,32(0)         	char ' '
422:  OUTC  0,0,0           	write char
423:  LD    0,1(5)          	load id value: c1
424:  OUT   0,0,0           	write ac
* write string " votos ("
425:  LDC   0,32(0)         	char ' '
426:  OUTC  0,0,0           	write char
427:  LDC   0,118(0)        	char 'v'
428:  OUTC  0,0,0           	write char
429:  LDC   0,111(0)        	char 'o'
430:  OUTC  0,0,0           	write char
431:  LDC   0,116(0)        	char 't'
432:  OUTC  0,0,0           	write char
433:  LDC   0,111(0)        	char 'o'
434:  OUTC  0,0,0           	write char
435:  LDC   0,115(0)        	char 's'
436:  OUTC  0,0,0           	write char
437:  LDC   0,32(0)         	char ' '
438:  OUTC  0,0,0           	write char
439:  LDC   0,40(0)         	char '('
440:  OUTC  0,0,0           	write char
* -> Op /
* -> Op *
441:  LD    0,1(5)          	load id value: c1
442:  LDC   1,1.0(0)        	conversión implícita int→float
443:  MUL   0,0,1           	ac = ac * 1.0
444:  ST    0,0(6)          	op: push left
445:  LDC   0,100.0(0)      	load const 100.0
446:  LD    1,0(6)          	op: load left
447:  MUL   0,1,0           	op *
* <- Op *
448:  ST    0,0(6)          	op: push left
449:  LD    0,5(5)          	load id value: total
450:  LDC   1,1.0(0)        	conversión implícita int→float
451:  MUL   0,0,1           	ac = ac * 1.0
452:  LD    1,0(6)          	op: load left
453:  DIV   0,1,0           	op /
* <- Op /
454:  OUT   0,0,0           	write ac
* write string "%)"
455:  LDC   0,37(0)         	char '%'
456:  OUTC  0,0,0           	write char
457:  LDC   0,41(0)         	char ')'
458:  OUTC  0,0,0           	write char
459:  LDC   0,10(0)         	write: salto de línea
460:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Candidato 2: "
461:  LDC   0,67(0)         	char 'C'
462:  OUTC  0,0,0           	write char
463:  LDC   0,97(0)         	char 'a'
464:  OUTC  0,0,0           	write char
465:  LDC   0,110(0)        	char 'n'
466:  OUTC  0,0,0           	write char
467:  LDC   0,100(0)        	char 'd'
468:  OUTC  0,0,0           	write char
469:  LDC   0,105(0)        	char 'i'
470:  OUTC  0,0,0           	write char
471:  LDC   0,100(0)        	char 'd'
472:  OUTC  0,0,0           	write char
473:  LDC   0,97(0)         	char 'a'
474:  OUTC  0,0,0           	write char
475:  LDC   0,116(0)        	char 't'
476:  OUTC  0,0,0           	write char
477:  LDC   0,111(0)        	char 'o'
478:  OUTC  0,0,0           	write char
479:  LDC   0,32(0)         	char ' '
480:  OUTC  0,0,0           	write char
481:  LDC   0,50(0)         	char '2'
482:  OUTC  0,0,0           	write char
483:  LDC   0,58(0)         	char ':'
484:  OUTC  0,0,0           	write char
485:  LDC   0,32(0)         	char ' '
486:  OUTC  0,0,0           	write char
487:  LD    0,2(5)          	load id value: c2
488:  OUT   0,0,0           	write ac
* write string " votos ("
489:  LDC   0,32(0)         	char ' '
490:  OUTC  0,0,0           	write char
491:  LDC   0,118(0)        	char 'v'
492:  OUTC  0,0,0           	write char
493:  LDC   0,111(0)        	char 'o'
494:  OUTC  0,0,0           	write char
495:  LDC   0,116(0)        	char 't'
496:  OUTC  0,0,0           	write char
497:  LDC   0,111(0)        	char 'o'
498:  OUTC  0,0,0           	write char
499:  LDC   0,115(0)        	char 's'
500:  OUTC  0,0,0           	write char
501:  LDC   0,32(0)         	char ' '
502:  OUTC  0,0,0           	write char
503:  LDC   0,40(0)         	char '('
504:  OUTC  0,0,0           	write char
* -> Op /
* -> Op *
505:  LD    0,2(5)          	load id value: c2
506:  LDC   1,1.0(0)        	conversión implícita int→float
507:  MUL   0,0,1           	ac = ac * 1.0
508:  ST    0,0(6)          	op: push left
509:  LDC   0,100.0(0)      	load const 100.0
510:  LD    1,0(6)          	op: load left
511:  MUL   0,1,0           	op *
* <- Op *
512:  ST    0,0(6)          	op: push left
513:  LD    0,5(5)          	load id value: total
514:  LDC   1,1.0(0)        	conversión implícita int→float
515:  MUL   0,0,1           	ac = ac * 1.0
516:  LD    1,0(6)          	op: load left
517:  DIV   0,1,0           	op /
* <- Op /
518:  OUT   0,0,0           	write ac
* write string "%)"
519:  LDC   0,37(0)         	char '%'
520:  OUTC  0,0,0           	write char
521:  LDC   0,41(0)         	char ')'
522:  OUTC  0,0,0           	write char
523:  LDC   0,10(0)         	write: salto de línea
524:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Candidato 3: "
525:  LDC   0,67(0)         	char 'C'
526:  OUTC  0,0,0           	write char
527:  LDC   0,97(0)         	char 'a'
528:  OUTC  0,0,0           	write char
529:  LDC   0,110(0)        	char 'n'
530:  OUTC  0,0,0           	write char
531:  LDC   0,100(0)        	char 'd'
532:  OUTC  0,0,0           	write char
533:  LDC   0,105(0)        	char 'i'
534:  OUTC  0,0,0           	write char
535:  LDC   0,100(0)        	char 'd'
536:  OUTC  0,0,0           	write char
537:  LDC   0,97(0)         	char 'a'
538:  OUTC  0,0,0           	write char
539:  LDC   0,116(0)        	char 't'
540:  OUTC  0,0,0           	write char
541:  LDC   0,111(0)        	char 'o'
542:  OUTC  0,0,0           	write char
543:  LDC   0,32(0)         	char ' '
544:  OUTC  0,0,0           	write char
545:  LDC   0,51(0)         	char '3'
546:  OUTC  0,0,0           	write char
547:  LDC   0,58(0)         	char ':'
548:  OUTC  0,0,0           	write char
549:  LDC   0,32(0)         	char ' '
550:  OUTC  0,0,0           	write char
551:  LD    0,3(5)          	load id value: c3
552:  OUT   0,0,0           	write ac
* write string " votos ("
553:  LDC   0,32(0)         	char ' '
554:  OUTC  0,0,0           	write char
555:  LDC   0,118(0)        	char 'v'
556:  OUTC  0,0,0           	write char
557:  LDC   0,111(0)        	char 'o'
558:  OUTC  0,0,0           	write char
559:  LDC   0,116(0)        	char 't'
560:  OUTC  0,0,0           	write char
561:  LDC   0,111(0)        	char 'o'
562:  OUTC  0,0,0           	write char
563:  LDC   0,115(0)        	char 's'
564:  OUTC  0,0,0           	write char
565:  LDC   0,32(0)         	char ' '
566:  OUTC  0,0,0           	write char
567:  LDC   0,40(0)         	char '('
568:  OUTC  0,0,0           	write char
* -> Op /
* -> Op *
569:  LD    0,3(5)          	load id value: c3
570:  LDC   1,1.0(0)        	conversión implícita int→float
571:  MUL   0,0,1           	ac = ac * 1.0
572:  ST    0,0(6)          	op: push left
573:  LDC   0,100.0(0)      	load const 100.0
574:  LD    1,0(6)          	op: load left
575:  MUL   0,1,0           	op *
* <- Op *
576:  ST    0,0(6)          	op: push left
577:  LD    0,5(5)          	load id value: total
578:  LDC   1,1.0(0)        	conversión implícita int→float
579:  MUL   0,0,1           	ac = ac * 1.0
580:  LD    1,0(6)          	op: load left
581:  DIV   0,1,0           	op /
* <- Op /
582:  OUT   0,0,0           	write ac
* write string "%)"
583:  LDC   0,37(0)         	char '%'
584:  OUTC  0,0,0           	write char
585:  LDC   0,41(0)         	char ')'
586:  OUTC  0,0,0           	write char
587:  LDC   0,10(0)         	write: salto de línea
588:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Candidato 4: "
589:  LDC   0,67(0)         	char 'C'
590:  OUTC  0,0,0           	write char
591:  LDC   0,97(0)         	char 'a'
592:  OUTC  0,0,0           	write char
593:  LDC   0,110(0)        	char 'n'
594:  OUTC  0,0,0           	write char
595:  LDC   0,100(0)        	char 'd'
596:  OUTC  0,0,0           	write char
597:  LDC   0,105(0)        	char 'i'
598:  OUTC  0,0,0           	write char
599:  LDC   0,100(0)        	char 'd'
600:  OUTC  0,0,0           	write char
601:  LDC   0,97(0)         	char 'a'
602:  OUTC  0,0,0           	write char
603:  LDC   0,116(0)        	char 't'
604:  OUTC  0,0,0           	write char
605:  LDC   0,111(0)        	char 'o'
606:  OUTC  0,0,0           	write char
607:  LDC   0,32(0)         	char ' '
608:  OUTC  0,0,0           	write char
609:  LDC   0,52(0)         	char '4'
610:  OUTC  0,0,0           	write char
611:  LDC   0,58(0)         	char ':'
612:  OUTC  0,0,0           	write char
613:  LDC   0,32(0)         	char ' '
614:  OUTC  0,0,0           	write char
615:  LD    0,4(5)          	load id value: c4
616:  OUT   0,0,0           	write ac
* write string " votos ("
617:  LDC   0,32(0)         	char ' '
618:  OUTC  0,0,0           	write char
619:  LDC   0,118(0)        	char 'v'
620:  OUTC  0,0,0           	write char
621:  LDC   0,111(0)        	char 'o'
622:  OUTC  0,0,0           	write char
623:  LDC   0,116(0)        	char 't'
624:  OUTC  0,0,0           	write char
625:  LDC   0,111(0)        	char 'o'
626:  OUTC  0,0,0           	write char
627:  LDC   0,115(0)        	char 's'
628:  OUTC  0,0,0           	write char
629:  LDC   0,32(0)         	char ' '
630:  OUTC  0,0,0           	write char
631:  LDC   0,40(0)         	char '('
632:  OUTC  0,0,0           	write char
* -> Op /
* -> Op *
633:  LD    0,4(5)          	load id value: c4
634:  LDC   1,1.0(0)        	conversión implícita int→float
635:  MUL   0,0,1           	ac = ac * 1.0
636:  ST    0,0(6)          	op: push left
637:  LDC   0,100.0(0)      	load const 100.0
638:  LD    1,0(6)          	op: load left
639:  MUL   0,1,0           	op *
* <- Op *
640:  ST    0,0(6)          	op: push left
641:  LD    0,5(5)          	load id value: total
642:  LDC   1,1.0(0)        	conversión implícita int→float
643:  MUL   0,0,1           	ac = ac * 1.0
644:  LD    1,0(6)          	op: load left
645:  DIV   0,1,0           	op /
* <- Op /
646:  OUT   0,0,0           	write ac
* write string "%)"
647:  LDC   0,37(0)         	char '%'
648:  OUTC  0,0,0           	write char
649:  LDC   0,41(0)         	char ')'
650:  OUTC  0,0,0           	write char
651:  LDC   0,10(0)         	write: salto de línea
652:  OUTC  0,0,0           	write: '\n'
* <- write
653:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> write: cout
* write string "Total de votos emitidos: "
654:  LDC   0,84(0)         	char 'T'
655:  OUTC  0,0,0           	write char
656:  LDC   0,111(0)        	char 'o'
657:  OUTC  0,0,0           	write char
658:  LDC   0,116(0)        	char 't'
659:  OUTC  0,0,0           	write char
660:  LDC   0,97(0)         	char 'a'
661:  OUTC  0,0,0           	write char
662:  LDC   0,108(0)        	char 'l'
663:  OUTC  0,0,0           	write char
664:  LDC   0,32(0)         	char ' '
665:  OUTC  0,0,0           	write char
666:  LDC   0,100(0)        	char 'd'
667:  OUTC  0,0,0           	write char
668:  LDC   0,101(0)        	char 'e'
669:  OUTC  0,0,0           	write char
670:  LDC   0,32(0)         	char ' '
671:  OUTC  0,0,0           	write char
672:  LDC   0,118(0)        	char 'v'
673:  OUTC  0,0,0           	write char
674:  LDC   0,111(0)        	char 'o'
675:  OUTC  0,0,0           	write char
676:  LDC   0,116(0)        	char 't'
677:  OUTC  0,0,0           	write char
678:  LDC   0,111(0)        	char 'o'
679:  OUTC  0,0,0           	write char
680:  LDC   0,115(0)        	char 's'
681:  OUTC  0,0,0           	write char
682:  LDC   0,32(0)         	char ' '
683:  OUTC  0,0,0           	write char
684:  LDC   0,101(0)        	char 'e'
685:  OUTC  0,0,0           	write char
686:  LDC   0,109(0)        	char 'm'
687:  OUTC  0,0,0           	write char
688:  LDC   0,105(0)        	char 'i'
689:  OUTC  0,0,0           	write char
690:  LDC   0,116(0)        	char 't'
691:  OUTC  0,0,0           	write char
692:  LDC   0,105(0)        	char 'i'
693:  OUTC  0,0,0           	write char
694:  LDC   0,100(0)        	char 'd'
695:  OUTC  0,0,0           	write char
696:  LDC   0,111(0)        	char 'o'
697:  OUTC  0,0,0           	write char
698:  LDC   0,115(0)        	char 's'
699:  OUTC  0,0,0           	write char
700:  LDC   0,58(0)         	char ':'
701:  OUTC  0,0,0           	write char
702:  LDC   0,32(0)         	char ' '
703:  OUTC  0,0,0           	write char
704:  LD    0,5(5)          	load id value: total
705:  OUT   0,0,0           	write ac
706:  LDC   0,10(0)         	write: salto de línea
707:  OUTC  0,0,0           	write: '\n'
* <- write
* End of execution.
708:  HALT  0,0,0
