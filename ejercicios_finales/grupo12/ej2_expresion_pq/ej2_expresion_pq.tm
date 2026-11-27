* Compilación a código TM
* Archivo: ej2_expresion_pq.tm
* Variables (st_lookup): p->0(gp), q->1(gp), valor->2(gp)
* Standard prelude:
  0:  LD    6,0(0)          	load maxaddress from location 0
  1:  ST    0,0(0)          	clear location 0
* End of standard prelude.
* -> write: cout
* write string "Ingrese el valor entero de P:"
  2:  LDC   0,73(0)         	char 'I'
  3:  OUTC  0,0,0           	write char
  4:  LDC   0,110(0)        	char 'n'
  5:  OUTC  0,0,0           	write char
  6:  LDC   0,103(0)        	char 'g'
  7:  OUTC  0,0,0           	write char
  8:  LDC   0,114(0)        	char 'r'
  9:  OUTC  0,0,0           	write char
 10:  LDC   0,101(0)        	char 'e'
 11:  OUTC  0,0,0           	write char
 12:  LDC   0,115(0)        	char 's'
 13:  OUTC  0,0,0           	write char
 14:  LDC   0,101(0)        	char 'e'
 15:  OUTC  0,0,0           	write char
 16:  LDC   0,32(0)         	char ' '
 17:  OUTC  0,0,0           	write char
 18:  LDC   0,101(0)        	char 'e'
 19:  OUTC  0,0,0           	write char
 20:  LDC   0,108(0)        	char 'l'
 21:  OUTC  0,0,0           	write char
 22:  LDC   0,32(0)         	char ' '
 23:  OUTC  0,0,0           	write char
 24:  LDC   0,118(0)        	char 'v'
 25:  OUTC  0,0,0           	write char
 26:  LDC   0,97(0)         	char 'a'
 27:  OUTC  0,0,0           	write char
 28:  LDC   0,108(0)        	char 'l'
 29:  OUTC  0,0,0           	write char
 30:  LDC   0,111(0)        	char 'o'
 31:  OUTC  0,0,0           	write char
 32:  LDC   0,114(0)        	char 'r'
 33:  OUTC  0,0,0           	write char
 34:  LDC   0,32(0)         	char ' '
 35:  OUTC  0,0,0           	write char
 36:  LDC   0,101(0)        	char 'e'
 37:  OUTC  0,0,0           	write char
 38:  LDC   0,110(0)        	char 'n'
 39:  OUTC  0,0,0           	write char
 40:  LDC   0,116(0)        	char 't'
 41:  OUTC  0,0,0           	write char
 42:  LDC   0,101(0)        	char 'e'
 43:  OUTC  0,0,0           	write char
 44:  LDC   0,114(0)        	char 'r'
 45:  OUTC  0,0,0           	write char
 46:  LDC   0,111(0)        	char 'o'
 47:  OUTC  0,0,0           	write char
 48:  LDC   0,32(0)         	char ' '
 49:  OUTC  0,0,0           	write char
 50:  LDC   0,100(0)        	char 'd'
 51:  OUTC  0,0,0           	write char
 52:  LDC   0,101(0)        	char 'e'
 53:  OUTC  0,0,0           	write char
 54:  LDC   0,32(0)         	char ' '
 55:  OUTC  0,0,0           	write char
 56:  LDC   0,80(0)         	char 'P'
 57:  OUTC  0,0,0           	write char
 58:  LDC   0,58(0)         	char ':'
 59:  OUTC  0,0,0           	write char
 60:  LDC   0,10(0)         	write: salto de línea
 61:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> p
 62:  IN    0,0,0           	read int value
 63:  ST    0,0(5)          	read: store value in p
* <- read
* -> write: cout
* write string "Ingrese el valor entero de Q:"
 64:  LDC   0,73(0)         	char 'I'
 65:  OUTC  0,0,0           	write char
 66:  LDC   0,110(0)        	char 'n'
 67:  OUTC  0,0,0           	write char
 68:  LDC   0,103(0)        	char 'g'
 69:  OUTC  0,0,0           	write char
 70:  LDC   0,114(0)        	char 'r'
 71:  OUTC  0,0,0           	write char
 72:  LDC   0,101(0)        	char 'e'
 73:  OUTC  0,0,0           	write char
 74:  LDC   0,115(0)        	char 's'
 75:  OUTC  0,0,0           	write char
 76:  LDC   0,101(0)        	char 'e'
 77:  OUTC  0,0,0           	write char
 78:  LDC   0,32(0)         	char ' '
 79:  OUTC  0,0,0           	write char
 80:  LDC   0,101(0)        	char 'e'
 81:  OUTC  0,0,0           	write char
 82:  LDC   0,108(0)        	char 'l'
 83:  OUTC  0,0,0           	write char
 84:  LDC   0,32(0)         	char ' '
 85:  OUTC  0,0,0           	write char
 86:  LDC   0,118(0)        	char 'v'
 87:  OUTC  0,0,0           	write char
 88:  LDC   0,97(0)         	char 'a'
 89:  OUTC  0,0,0           	write char
 90:  LDC   0,108(0)        	char 'l'
 91:  OUTC  0,0,0           	write char
 92:  LDC   0,111(0)        	char 'o'
 93:  OUTC  0,0,0           	write char
 94:  LDC   0,114(0)        	char 'r'
 95:  OUTC  0,0,0           	write char
 96:  LDC   0,32(0)         	char ' '
 97:  OUTC  0,0,0           	write char
 98:  LDC   0,101(0)        	char 'e'
 99:  OUTC  0,0,0           	write char
100:  LDC   0,110(0)        	char 'n'
101:  OUTC  0,0,0           	write char
102:  LDC   0,116(0)        	char 't'
103:  OUTC  0,0,0           	write char
104:  LDC   0,101(0)        	char 'e'
105:  OUTC  0,0,0           	write char
106:  LDC   0,114(0)        	char 'r'
107:  OUTC  0,0,0           	write char
108:  LDC   0,111(0)        	char 'o'
109:  OUTC  0,0,0           	write char
110:  LDC   0,32(0)         	char ' '
111:  OUTC  0,0,0           	write char
112:  LDC   0,100(0)        	char 'd'
113:  OUTC  0,0,0           	write char
114:  LDC   0,101(0)        	char 'e'
115:  OUTC  0,0,0           	write char
116:  LDC   0,32(0)         	char ' '
117:  OUTC  0,0,0           	write char
118:  LDC   0,81(0)         	char 'Q'
119:  OUTC  0,0,0           	write char
120:  LDC   0,58(0)         	char ':'
121:  OUTC  0,0,0           	write char
122:  LDC   0,10(0)         	write: salto de línea
123:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> q
124:  IN    0,0,0           	read int value
125:  ST    0,1(5)          	read: store value in q
* <- read
* -> assign: valor
* -> Op -
* -> Op +
* -> Op ^
126:  LD    0,0(5)          	load id value: p
127:  ST    0,0(6)          	op: push left
128:  LDC   0,3(0)          	load const 3
129:  LD    1,0(6)          	op: load left
130:  ST    0,-1(6)         	op ^: contador = exponente
131:  LDC   0,1(0)          	op ^: resultado = 1
132:  ST    0,-2(6)         	op ^: guardar resultado
133:  LD    0,-1(6)         	op ^: cargar contador
134:  JLE   0,8(7)          	op ^: contador <= 0 -> fin
135:  LD    0,-2(6)         	op ^: cargar resultado
136:  LD    1,0(6)          	op ^: cargar base
137:  MUL   0,0,1           	op ^: resultado * base
138:  ST    0,-2(6)         	op ^: guardar resultado
139:  LD    0,-1(6)         	op ^: cargar contador
140:  LDA   0,-1(0)         	op ^: contador - 1
141:  ST    0,-1(6)         	op ^: guardar contador
142:  LDA   7,-10(7)        	op ^: repetir
143:  LD    0,-2(6)         	op ^: ac = resultado
* <- Op ^
144:  ST    0,0(6)          	op: push left
* -> Op ^
145:  LD    0,1(5)          	load id value: q
146:  ST    0,-1(6)         	op: push left
147:  LDC   0,4(0)          	load const 4
148:  LD    1,-1(6)         	op: load left
149:  ST    0,-2(6)         	op ^: contador = exponente
150:  LDC   0,1(0)          	op ^: resultado = 1
151:  ST    0,-3(6)         	op ^: guardar resultado
152:  LD    0,-2(6)         	op ^: cargar contador
153:  JLE   0,8(7)          	op ^: contador <= 0 -> fin
154:  LD    0,-3(6)         	op ^: cargar resultado
155:  LD    1,-1(6)         	op ^: cargar base
156:  MUL   0,0,1           	op ^: resultado * base
157:  ST    0,-3(6)         	op ^: guardar resultado
158:  LD    0,-2(6)         	op ^: cargar contador
159:  LDA   0,-1(0)         	op ^: contador - 1
160:  ST    0,-2(6)         	op ^: guardar contador
161:  LDA   7,-10(7)        	op ^: repetir
162:  LD    0,-3(6)         	op ^: ac = resultado
* <- Op ^
163:  LD    1,0(6)          	op: load left
164:  ADD   0,1,0           	op +
* <- Op +
165:  ST    0,0(6)          	op: push left
* -> Op *
166:  LDC   0,2(0)          	load const 2
167:  ST    0,-1(6)         	op: push left
* -> Op ^
168:  LD    0,0(5)          	load id value: p
169:  ST    0,-2(6)         	op: push left
170:  LDC   0,2(0)          	load const 2
171:  LD    1,-2(6)         	op: load left
172:  ST    0,-3(6)         	op ^: contador = exponente
173:  LDC   0,1(0)          	op ^: resultado = 1
174:  ST    0,-4(6)         	op ^: guardar resultado
175:  LD    0,-3(6)         	op ^: cargar contador
176:  JLE   0,8(7)          	op ^: contador <= 0 -> fin
177:  LD    0,-4(6)         	op ^: cargar resultado
178:  LD    1,-2(6)         	op ^: cargar base
179:  MUL   0,0,1           	op ^: resultado * base
180:  ST    0,-4(6)         	op ^: guardar resultado
181:  LD    0,-3(6)         	op ^: cargar contador
182:  LDA   0,-1(0)         	op ^: contador - 1
183:  ST    0,-3(6)         	op ^: guardar contador
184:  LDA   7,-10(7)        	op ^: repetir
185:  LD    0,-4(6)         	op ^: ac = resultado
* <- Op ^
186:  LD    1,-1(6)         	op: load left
187:  MUL   0,1,0           	op *
* <- Op *
188:  LD    1,0(6)          	op: load left
189:  SUB   0,1,0           	op -
* <- Op -
190:  ST    0,2(5)          	assign: store value in valor
* <- assign
* -> write: cout
* write string "Valores ingresados -> P = "
191:  LDC   0,86(0)         	char 'V'
192:  OUTC  0,0,0           	write char
193:  LDC   0,97(0)         	char 'a'
194:  OUTC  0,0,0           	write char
195:  LDC   0,108(0)        	char 'l'
196:  OUTC  0,0,0           	write char
197:  LDC   0,111(0)        	char 'o'
198:  OUTC  0,0,0           	write char
199:  LDC   0,114(0)        	char 'r'
200:  OUTC  0,0,0           	write char
201:  LDC   0,101(0)        	char 'e'
202:  OUTC  0,0,0           	write char
203:  LDC   0,115(0)        	char 's'
204:  OUTC  0,0,0           	write char
205:  LDC   0,32(0)         	char ' '
206:  OUTC  0,0,0           	write char
207:  LDC   0,105(0)        	char 'i'
208:  OUTC  0,0,0           	write char
209:  LDC   0,110(0)        	char 'n'
210:  OUTC  0,0,0           	write char
211:  LDC   0,103(0)        	char 'g'
212:  OUTC  0,0,0           	write char
213:  LDC   0,114(0)        	char 'r'
214:  OUTC  0,0,0           	write char
215:  LDC   0,101(0)        	char 'e'
216:  OUTC  0,0,0           	write char
217:  LDC   0,115(0)        	char 's'
218:  OUTC  0,0,0           	write char
219:  LDC   0,97(0)         	char 'a'
220:  OUTC  0,0,0           	write char
221:  LDC   0,100(0)        	char 'd'
222:  OUTC  0,0,0           	write char
223:  LDC   0,111(0)        	char 'o'
224:  OUTC  0,0,0           	write char
225:  LDC   0,115(0)        	char 's'
226:  OUTC  0,0,0           	write char
227:  LDC   0,32(0)         	char ' '
228:  OUTC  0,0,0           	write char
229:  LDC   0,45(0)         	char '-'
230:  OUTC  0,0,0           	write char
231:  LDC   0,62(0)         	char '>'
232:  OUTC  0,0,0           	write char
233:  LDC   0,32(0)         	char ' '
234:  OUTC  0,0,0           	write char
235:  LDC   0,80(0)         	char 'P'
236:  OUTC  0,0,0           	write char
237:  LDC   0,32(0)         	char ' '
238:  OUTC  0,0,0           	write char
239:  LDC   0,61(0)         	char '='
240:  OUTC  0,0,0           	write char
241:  LDC   0,32(0)         	char ' '
242:  OUTC  0,0,0           	write char
243:  LD    0,0(5)          	load id value: p
244:  OUT   0,0,0           	write ac
* write string ", Q = "
245:  LDC   0,44(0)         	char ','
246:  OUTC  0,0,0           	write char
247:  LDC   0,32(0)         	char ' '
248:  OUTC  0,0,0           	write char
249:  LDC   0,81(0)         	char 'Q'
250:  OUTC  0,0,0           	write char
251:  LDC   0,32(0)         	char ' '
252:  OUTC  0,0,0           	write char
253:  LDC   0,61(0)         	char '='
254:  OUTC  0,0,0           	write char
255:  LDC   0,32(0)         	char ' '
256:  OUTC  0,0,0           	write char
257:  LD    0,1(5)          	load id value: q
258:  OUT   0,0,0           	write ac
259:  LDC   0,10(0)         	write: salto de línea
260:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Resultado de P^3 + Q^4 - 2*P^2 = "
261:  LDC   0,82(0)         	char 'R'
262:  OUTC  0,0,0           	write char
263:  LDC   0,101(0)        	char 'e'
264:  OUTC  0,0,0           	write char
265:  LDC   0,115(0)        	char 's'
266:  OUTC  0,0,0           	write char
267:  LDC   0,117(0)        	char 'u'
268:  OUTC  0,0,0           	write char
269:  LDC   0,108(0)        	char 'l'
270:  OUTC  0,0,0           	write char
271:  LDC   0,116(0)        	char 't'
272:  OUTC  0,0,0           	write char
273:  LDC   0,97(0)         	char 'a'
274:  OUTC  0,0,0           	write char
275:  LDC   0,100(0)        	char 'd'
276:  OUTC  0,0,0           	write char
277:  LDC   0,111(0)        	char 'o'
278:  OUTC  0,0,0           	write char
279:  LDC   0,32(0)         	char ' '
280:  OUTC  0,0,0           	write char
281:  LDC   0,100(0)        	char 'd'
282:  OUTC  0,0,0           	write char
283:  LDC   0,101(0)        	char 'e'
284:  OUTC  0,0,0           	write char
285:  LDC   0,32(0)         	char ' '
286:  OUTC  0,0,0           	write char
287:  LDC   0,80(0)         	char 'P'
288:  OUTC  0,0,0           	write char
289:  LDC   0,94(0)         	char '^'
290:  OUTC  0,0,0           	write char
291:  LDC   0,51(0)         	char '3'
292:  OUTC  0,0,0           	write char
293:  LDC   0,32(0)         	char ' '
294:  OUTC  0,0,0           	write char
295:  LDC   0,43(0)         	char '+'
296:  OUTC  0,0,0           	write char
297:  LDC   0,32(0)         	char ' '
298:  OUTC  0,0,0           	write char
299:  LDC   0,81(0)         	char 'Q'
300:  OUTC  0,0,0           	write char
301:  LDC   0,94(0)         	char '^'
302:  OUTC  0,0,0           	write char
303:  LDC   0,52(0)         	char '4'
304:  OUTC  0,0,0           	write char
305:  LDC   0,32(0)         	char ' '
306:  OUTC  0,0,0           	write char
307:  LDC   0,45(0)         	char '-'
308:  OUTC  0,0,0           	write char
309:  LDC   0,32(0)         	char ' '
310:  OUTC  0,0,0           	write char
311:  LDC   0,50(0)         	char '2'
312:  OUTC  0,0,0           	write char
313:  LDC   0,42(0)         	char '*'
314:  OUTC  0,0,0           	write char
315:  LDC   0,80(0)         	char 'P'
316:  OUTC  0,0,0           	write char
317:  LDC   0,94(0)         	char '^'
318:  OUTC  0,0,0           	write char
319:  LDC   0,50(0)         	char '2'
320:  OUTC  0,0,0           	write char
321:  LDC   0,32(0)         	char ' '
322:  OUTC  0,0,0           	write char
323:  LDC   0,61(0)         	char '='
324:  OUTC  0,0,0           	write char
325:  LDC   0,32(0)         	char ' '
326:  OUTC  0,0,0           	write char
327:  LD    0,2(5)          	load id value: valor
328:  OUT   0,0,0           	write ac
329:  LDC   0,10(0)         	write: salto de línea
330:  OUTC  0,0,0           	write: '\n'
* <- write
* -> if
* -> Op <
331:  LD    0,2(5)          	load id value: valor
332:  ST    0,0(6)          	op: push left
333:  LDC   0,680(0)        	load const 680
334:  LD    1,0(6)          	op: load left
335:  SUB   0,1,0           	op <
336:  JLT   0,2(7)          	br if true
337:  LDC   0,0(0)          	false case
338:  LDA   7,1(7)          	unconditional jmp
339:  LDC   0,1(0)          	true case
* <- Op <
340:  JEQ   0,135(7)        	if: jmp to else
* if: jump to else belongs here
* -> write: cout
* write string "Cumple la condicion (< 680): P = "
341:  LDC   0,67(0)         	char 'C'
342:  OUTC  0,0,0           	write char
343:  LDC   0,117(0)        	char 'u'
344:  OUTC  0,0,0           	write char
345:  LDC   0,109(0)        	char 'm'
346:  OUTC  0,0,0           	write char
347:  LDC   0,112(0)        	char 'p'
348:  OUTC  0,0,0           	write char
349:  LDC   0,108(0)        	char 'l'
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
361:  LDC   0,99(0)         	char 'c'
362:  OUTC  0,0,0           	write char
363:  LDC   0,111(0)        	char 'o'
364:  OUTC  0,0,0           	write char
365:  LDC   0,110(0)        	char 'n'
366:  OUTC  0,0,0           	write char
367:  LDC   0,100(0)        	char 'd'
368:  OUTC  0,0,0           	write char
369:  LDC   0,105(0)        	char 'i'
370:  OUTC  0,0,0           	write char
371:  LDC   0,99(0)         	char 'c'
372:  OUTC  0,0,0           	write char
373:  LDC   0,105(0)        	char 'i'
374:  OUTC  0,0,0           	write char
375:  LDC   0,111(0)        	char 'o'
376:  OUTC  0,0,0           	write char
377:  LDC   0,110(0)        	char 'n'
378:  OUTC  0,0,0           	write char
379:  LDC   0,32(0)         	char ' '
380:  OUTC  0,0,0           	write char
381:  LDC   0,40(0)         	char '('
382:  OUTC  0,0,0           	write char
383:  LDC   0,60(0)         	char '<'
384:  OUTC  0,0,0           	write char
385:  LDC   0,32(0)         	char ' '
386:  OUTC  0,0,0           	write char
387:  LDC   0,54(0)         	char '6'
388:  OUTC  0,0,0           	write char
389:  LDC   0,56(0)         	char '8'
390:  OUTC  0,0,0           	write char
391:  LDC   0,48(0)         	char '0'
392:  OUTC  0,0,0           	write char
393:  LDC   0,41(0)         	char ')'
394:  OUTC  0,0,0           	write char
395:  LDC   0,58(0)         	char ':'
396:  OUTC  0,0,0           	write char
397:  LDC   0,32(0)         	char ' '
398:  OUTC  0,0,0           	write char
399:  LDC   0,80(0)         	char 'P'
400:  OUTC  0,0,0           	write char
401:  LDC   0,32(0)         	char ' '
402:  OUTC  0,0,0           	write char
403:  LDC   0,61(0)         	char '='
404:  OUTC  0,0,0           	write char
405:  LDC   0,32(0)         	char ' '
406:  OUTC  0,0,0           	write char
407:  LD    0,0(5)          	load id value: p
408:  OUT   0,0,0           	write ac
* write string " y Q = "
409:  LDC   0,32(0)         	char ' '
410:  OUTC  0,0,0           	write char
411:  LDC   0,121(0)        	char 'y'
412:  OUTC  0,0,0           	write char
413:  LDC   0,32(0)         	char ' '
414:  OUTC  0,0,0           	write char
415:  LDC   0,81(0)         	char 'Q'
416:  OUTC  0,0,0           	write char
417:  LDC   0,32(0)         	char ' '
418:  OUTC  0,0,0           	write char
419:  LDC   0,61(0)         	char '='
420:  OUTC  0,0,0           	write char
421:  LDC   0,32(0)         	char ' '
422:  OUTC  0,0,0           	write char
423:  LD    0,1(5)          	load id value: q
424:  OUT   0,0,0           	write ac
* write string " satisfacen la expresion"
425:  LDC   0,32(0)         	char ' '
426:  OUTC  0,0,0           	write char
427:  LDC   0,115(0)        	char 's'
428:  OUTC  0,0,0           	write char
429:  LDC   0,97(0)         	char 'a'
430:  OUTC  0,0,0           	write char
431:  LDC   0,116(0)        	char 't'
432:  OUTC  0,0,0           	write char
433:  LDC   0,105(0)        	char 'i'
434:  OUTC  0,0,0           	write char
435:  LDC   0,115(0)        	char 's'
436:  OUTC  0,0,0           	write char
437:  LDC   0,102(0)        	char 'f'
438:  OUTC  0,0,0           	write char
439:  LDC   0,97(0)         	char 'a'
440:  OUTC  0,0,0           	write char
441:  LDC   0,99(0)         	char 'c'
442:  OUTC  0,0,0           	write char
443:  LDC   0,101(0)        	char 'e'
444:  OUTC  0,0,0           	write char
445:  LDC   0,110(0)        	char 'n'
446:  OUTC  0,0,0           	write char
447:  LDC   0,32(0)         	char ' '
448:  OUTC  0,0,0           	write char
449:  LDC   0,108(0)        	char 'l'
450:  OUTC  0,0,0           	write char
451:  LDC   0,97(0)         	char 'a'
452:  OUTC  0,0,0           	write char
453:  LDC   0,32(0)         	char ' '
454:  OUTC  0,0,0           	write char
455:  LDC   0,101(0)        	char 'e'
456:  OUTC  0,0,0           	write char
457:  LDC   0,120(0)        	char 'x'
458:  OUTC  0,0,0           	write char
459:  LDC   0,112(0)        	char 'p'
460:  OUTC  0,0,0           	write char
461:  LDC   0,114(0)        	char 'r'
462:  OUTC  0,0,0           	write char
463:  LDC   0,101(0)        	char 'e'
464:  OUTC  0,0,0           	write char
465:  LDC   0,115(0)        	char 's'
466:  OUTC  0,0,0           	write char
467:  LDC   0,105(0)        	char 'i'
468:  OUTC  0,0,0           	write char
469:  LDC   0,111(0)        	char 'o'
470:  OUTC  0,0,0           	write char
471:  LDC   0,110(0)        	char 'n'
472:  OUTC  0,0,0           	write char
473:  LDC   0,10(0)         	write: salto de línea
474:  OUTC  0,0,0           	write: '\n'
* <- write
475:  LDA   7,148(7)        	jmp to end
* if: jump to end belongs here
* -> write: cout
* write string "No cumple la condicion (>= 680): P = "
476:  LDC   0,78(0)         	char 'N'
477:  OUTC  0,0,0           	write char
478:  LDC   0,111(0)        	char 'o'
479:  OUTC  0,0,0           	write char
480:  LDC   0,32(0)         	char ' '
481:  OUTC  0,0,0           	write char
482:  LDC   0,99(0)         	char 'c'
483:  OUTC  0,0,0           	write char
484:  LDC   0,117(0)        	char 'u'
485:  OUTC  0,0,0           	write char
486:  LDC   0,109(0)        	char 'm'
487:  OUTC  0,0,0           	write char
488:  LDC   0,112(0)        	char 'p'
489:  OUTC  0,0,0           	write char
490:  LDC   0,108(0)        	char 'l'
491:  OUTC  0,0,0           	write char
492:  LDC   0,101(0)        	char 'e'
493:  OUTC  0,0,0           	write char
494:  LDC   0,32(0)         	char ' '
495:  OUTC  0,0,0           	write char
496:  LDC   0,108(0)        	char 'l'
497:  OUTC  0,0,0           	write char
498:  LDC   0,97(0)         	char 'a'
499:  OUTC  0,0,0           	write char
500:  LDC   0,32(0)         	char ' '
501:  OUTC  0,0,0           	write char
502:  LDC   0,99(0)         	char 'c'
503:  OUTC  0,0,0           	write char
504:  LDC   0,111(0)        	char 'o'
505:  OUTC  0,0,0           	write char
506:  LDC   0,110(0)        	char 'n'
507:  OUTC  0,0,0           	write char
508:  LDC   0,100(0)        	char 'd'
509:  OUTC  0,0,0           	write char
510:  LDC   0,105(0)        	char 'i'
511:  OUTC  0,0,0           	write char
512:  LDC   0,99(0)         	char 'c'
513:  OUTC  0,0,0           	write char
514:  LDC   0,105(0)        	char 'i'
515:  OUTC  0,0,0           	write char
516:  LDC   0,111(0)        	char 'o'
517:  OUTC  0,0,0           	write char
518:  LDC   0,110(0)        	char 'n'
519:  OUTC  0,0,0           	write char
520:  LDC   0,32(0)         	char ' '
521:  OUTC  0,0,0           	write char
522:  LDC   0,40(0)         	char '('
523:  OUTC  0,0,0           	write char
524:  LDC   0,62(0)         	char '>'
525:  OUTC  0,0,0           	write char
526:  LDC   0,61(0)         	char '='
527:  OUTC  0,0,0           	write char
528:  LDC   0,32(0)         	char ' '
529:  OUTC  0,0,0           	write char
530:  LDC   0,54(0)         	char '6'
531:  OUTC  0,0,0           	write char
532:  LDC   0,56(0)         	char '8'
533:  OUTC  0,0,0           	write char
534:  LDC   0,48(0)         	char '0'
535:  OUTC  0,0,0           	write char
536:  LDC   0,41(0)         	char ')'
537:  OUTC  0,0,0           	write char
538:  LDC   0,58(0)         	char ':'
539:  OUTC  0,0,0           	write char
540:  LDC   0,32(0)         	char ' '
541:  OUTC  0,0,0           	write char
542:  LDC   0,80(0)         	char 'P'
543:  OUTC  0,0,0           	write char
544:  LDC   0,32(0)         	char ' '
545:  OUTC  0,0,0           	write char
546:  LDC   0,61(0)         	char '='
547:  OUTC  0,0,0           	write char
548:  LDC   0,32(0)         	char ' '
549:  OUTC  0,0,0           	write char
550:  LD    0,0(5)          	load id value: p
551:  OUT   0,0,0           	write ac
* write string " y Q = "
552:  LDC   0,32(0)         	char ' '
553:  OUTC  0,0,0           	write char
554:  LDC   0,121(0)        	char 'y'
555:  OUTC  0,0,0           	write char
556:  LDC   0,32(0)         	char ' '
557:  OUTC  0,0,0           	write char
558:  LDC   0,81(0)         	char 'Q'
559:  OUTC  0,0,0           	write char
560:  LDC   0,32(0)         	char ' '
561:  OUTC  0,0,0           	write char
562:  LDC   0,61(0)         	char '='
563:  OUTC  0,0,0           	write char
564:  LDC   0,32(0)         	char ' '
565:  OUTC  0,0,0           	write char
566:  LD    0,1(5)          	load id value: q
567:  OUT   0,0,0           	write ac
* write string " no satisfacen la expresion"
568:  LDC   0,32(0)         	char ' '
569:  OUTC  0,0,0           	write char
570:  LDC   0,110(0)        	char 'n'
571:  OUTC  0,0,0           	write char
572:  LDC   0,111(0)        	char 'o'
573:  OUTC  0,0,0           	write char
574:  LDC   0,32(0)         	char ' '
575:  OUTC  0,0,0           	write char
576:  LDC   0,115(0)        	char 's'
577:  OUTC  0,0,0           	write char
578:  LDC   0,97(0)         	char 'a'
579:  OUTC  0,0,0           	write char
580:  LDC   0,116(0)        	char 't'
581:  OUTC  0,0,0           	write char
582:  LDC   0,105(0)        	char 'i'
583:  OUTC  0,0,0           	write char
584:  LDC   0,115(0)        	char 's'
585:  OUTC  0,0,0           	write char
586:  LDC   0,102(0)        	char 'f'
587:  OUTC  0,0,0           	write char
588:  LDC   0,97(0)         	char 'a'
589:  OUTC  0,0,0           	write char
590:  LDC   0,99(0)         	char 'c'
591:  OUTC  0,0,0           	write char
592:  LDC   0,101(0)        	char 'e'
593:  OUTC  0,0,0           	write char
594:  LDC   0,110(0)        	char 'n'
595:  OUTC  0,0,0           	write char
596:  LDC   0,32(0)         	char ' '
597:  OUTC  0,0,0           	write char
598:  LDC   0,108(0)        	char 'l'
599:  OUTC  0,0,0           	write char
600:  LDC   0,97(0)         	char 'a'
601:  OUTC  0,0,0           	write char
602:  LDC   0,32(0)         	char ' '
603:  OUTC  0,0,0           	write char
604:  LDC   0,101(0)        	char 'e'
605:  OUTC  0,0,0           	write char
606:  LDC   0,120(0)        	char 'x'
607:  OUTC  0,0,0           	write char
608:  LDC   0,112(0)        	char 'p'
609:  OUTC  0,0,0           	write char
610:  LDC   0,114(0)        	char 'r'
611:  OUTC  0,0,0           	write char
612:  LDC   0,101(0)        	char 'e'
613:  OUTC  0,0,0           	write char
614:  LDC   0,115(0)        	char 's'
615:  OUTC  0,0,0           	write char
616:  LDC   0,105(0)        	char 'i'
617:  OUTC  0,0,0           	write char
618:  LDC   0,111(0)        	char 'o'
619:  OUTC  0,0,0           	write char
620:  LDC   0,110(0)        	char 'n'
621:  OUTC  0,0,0           	write char
622:  LDC   0,10(0)         	write: salto de línea
623:  OUTC  0,0,0           	write: '\n'
* <- write
* <- if
* End of execution.
624:  HALT  0,0,0
