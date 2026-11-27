* Compilación a código TM
* Archivo: ej5_estadio.tm
* Variables (st_lookup): clave->0(gp), cant->1(gp), b1->2(gp), b2->3(gp), b3->4(gp), b4->5(gp), b5->6(gp), p1->7(gp), p2->8(gp), p3->9(gp), p4->10(gp), p5->11(gp), precio->12(gp), importe->13(gp), total->14(gp)
* Standard prelude:
  0:  LD    6,0(0)          	load maxaddress from location 0
  1:  ST    0,0(0)          	clear location 0
* End of standard prelude.
  2:  LDC   0,0.0(0)        	float p1 = 0.0
  3:  ST    0,7(5)          	inicializar: p1
  4:  LDC   0,0.0(0)        	float p2 = 0.0
  5:  ST    0,8(5)          	inicializar: p2
  6:  LDC   0,0.0(0)        	float p3 = 0.0
  7:  ST    0,9(5)          	inicializar: p3
  8:  LDC   0,0.0(0)        	float p4 = 0.0
  9:  ST    0,10(5)         	inicializar: p4
 10:  LDC   0,0.0(0)        	float p5 = 0.0
 11:  ST    0,11(5)         	inicializar: p5
 12:  LDC   0,0.0(0)        	float precio = 0.0
 13:  ST    0,12(5)         	inicializar: precio
 14:  LDC   0,0.0(0)        	float importe = 0.0
 15:  ST    0,13(5)         	inicializar: importe
 16:  LDC   0,0.0(0)        	float total = 0.0
 17:  ST    0,14(5)         	inicializar: total
* -> write: cout
* write string "Ingrese precios P1 P2 P3 P4 P5:"
 18:  LDC   0,73(0)         	char 'I'
 19:  OUTC  0,0,0           	write char
 20:  LDC   0,110(0)        	char 'n'
 21:  OUTC  0,0,0           	write char
 22:  LDC   0,103(0)        	char 'g'
 23:  OUTC  0,0,0           	write char
 24:  LDC   0,114(0)        	char 'r'
 25:  OUTC  0,0,0           	write char
 26:  LDC   0,101(0)        	char 'e'
 27:  OUTC  0,0,0           	write char
 28:  LDC   0,115(0)        	char 's'
 29:  OUTC  0,0,0           	write char
 30:  LDC   0,101(0)        	char 'e'
 31:  OUTC  0,0,0           	write char
 32:  LDC   0,32(0)         	char ' '
 33:  OUTC  0,0,0           	write char
 34:  LDC   0,112(0)        	char 'p'
 35:  OUTC  0,0,0           	write char
 36:  LDC   0,114(0)        	char 'r'
 37:  OUTC  0,0,0           	write char
 38:  LDC   0,101(0)        	char 'e'
 39:  OUTC  0,0,0           	write char
 40:  LDC   0,99(0)         	char 'c'
 41:  OUTC  0,0,0           	write char
 42:  LDC   0,105(0)        	char 'i'
 43:  OUTC  0,0,0           	write char
 44:  LDC   0,111(0)        	char 'o'
 45:  OUTC  0,0,0           	write char
 46:  LDC   0,115(0)        	char 's'
 47:  OUTC  0,0,0           	write char
 48:  LDC   0,32(0)         	char ' '
 49:  OUTC  0,0,0           	write char
 50:  LDC   0,80(0)         	char 'P'
 51:  OUTC  0,0,0           	write char
 52:  LDC   0,49(0)         	char '1'
 53:  OUTC  0,0,0           	write char
 54:  LDC   0,32(0)         	char ' '
 55:  OUTC  0,0,0           	write char
 56:  LDC   0,80(0)         	char 'P'
 57:  OUTC  0,0,0           	write char
 58:  LDC   0,50(0)         	char '2'
 59:  OUTC  0,0,0           	write char
 60:  LDC   0,32(0)         	char ' '
 61:  OUTC  0,0,0           	write char
 62:  LDC   0,80(0)         	char 'P'
 63:  OUTC  0,0,0           	write char
 64:  LDC   0,51(0)         	char '3'
 65:  OUTC  0,0,0           	write char
 66:  LDC   0,32(0)         	char ' '
 67:  OUTC  0,0,0           	write char
 68:  LDC   0,80(0)         	char 'P'
 69:  OUTC  0,0,0           	write char
 70:  LDC   0,52(0)         	char '4'
 71:  OUTC  0,0,0           	write char
 72:  LDC   0,32(0)         	char ' '
 73:  OUTC  0,0,0           	write char
 74:  LDC   0,80(0)         	char 'P'
 75:  OUTC  0,0,0           	write char
 76:  LDC   0,53(0)         	char '5'
 77:  OUTC  0,0,0           	write char
 78:  LDC   0,58(0)         	char ':'
 79:  OUTC  0,0,0           	write char
 80:  LDC   0,10(0)         	write: salto de línea
 81:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> p1
 82:  IN    0,0,0           	read float value
 83:  LDC   1,1.0(0)        	read: valor leído como float
 84:  MUL   0,0,1           	ac = ac * 1.0
 85:  ST    0,7(5)          	read: store value in p1
* <- read
* -> read: cin >> p2
 86:  IN    0,0,0           	read float value
 87:  LDC   1,1.0(0)        	read: valor leído como float
 88:  MUL   0,0,1           	ac = ac * 1.0
 89:  ST    0,8(5)          	read: store value in p2
* <- read
* -> read: cin >> p3
 90:  IN    0,0,0           	read float value
 91:  LDC   1,1.0(0)        	read: valor leído como float
 92:  MUL   0,0,1           	ac = ac * 1.0
 93:  ST    0,9(5)          	read: store value in p3
* <- read
* -> read: cin >> p4
 94:  IN    0,0,0           	read float value
 95:  LDC   1,1.0(0)        	read: valor leído como float
 96:  MUL   0,0,1           	ac = ac * 1.0
 97:  ST    0,10(5)         	read: store value in p4
* <- read
* -> read: cin >> p5
 98:  IN    0,0,0           	read float value
 99:  LDC   1,1.0(0)        	read: valor leído como float
100:  MUL   0,0,1           	ac = ac * 1.0
101:  ST    0,11(5)         	read: store value in p5
* <- read
* -> assign: b1
102:  LDC   0,0(0)          	load const 0
103:  ST    0,2(5)          	assign: store value in b1
* <- assign
* -> assign: b2
104:  LDC   0,0(0)          	load const 0
105:  ST    0,3(5)          	assign: store value in b2
* <- assign
* -> assign: b3
106:  LDC   0,0(0)          	load const 0
107:  ST    0,4(5)          	assign: store value in b3
* <- assign
* -> assign: b4
108:  LDC   0,0(0)          	load const 0
109:  ST    0,5(5)          	assign: store value in b4
* <- assign
* -> assign: b5
110:  LDC   0,0(0)          	load const 0
111:  ST    0,6(5)          	assign: store value in b5
* <- assign
* -> assign: total
112:  LDC   0,0.0(0)        	load const 0.0
113:  ST    0,14(5)         	assign: store value in total
* <- assign
* -> write: cout
* write string "Ingrese clave (1..5) y cantidad (-1 -1 fin):"
114:  LDC   0,73(0)         	char 'I'
115:  OUTC  0,0,0           	write char
116:  LDC   0,110(0)        	char 'n'
117:  OUTC  0,0,0           	write char
118:  LDC   0,103(0)        	char 'g'
119:  OUTC  0,0,0           	write char
120:  LDC   0,114(0)        	char 'r'
121:  OUTC  0,0,0           	write char
122:  LDC   0,101(0)        	char 'e'
123:  OUTC  0,0,0           	write char
124:  LDC   0,115(0)        	char 's'
125:  OUTC  0,0,0           	write char
126:  LDC   0,101(0)        	char 'e'
127:  OUTC  0,0,0           	write char
128:  LDC   0,32(0)         	char ' '
129:  OUTC  0,0,0           	write char
130:  LDC   0,99(0)         	char 'c'
131:  OUTC  0,0,0           	write char
132:  LDC   0,108(0)        	char 'l'
133:  OUTC  0,0,0           	write char
134:  LDC   0,97(0)         	char 'a'
135:  OUTC  0,0,0           	write char
136:  LDC   0,118(0)        	char 'v'
137:  OUTC  0,0,0           	write char
138:  LDC   0,101(0)        	char 'e'
139:  OUTC  0,0,0           	write char
140:  LDC   0,32(0)         	char ' '
141:  OUTC  0,0,0           	write char
142:  LDC   0,40(0)         	char '('
143:  OUTC  0,0,0           	write char
144:  LDC   0,49(0)         	char '1'
145:  OUTC  0,0,0           	write char
146:  LDC   0,46(0)         	char '.'
147:  OUTC  0,0,0           	write char
148:  LDC   0,46(0)         	char '.'
149:  OUTC  0,0,0           	write char
150:  LDC   0,53(0)         	char '5'
151:  OUTC  0,0,0           	write char
152:  LDC   0,41(0)         	char ')'
153:  OUTC  0,0,0           	write char
154:  LDC   0,32(0)         	char ' '
155:  OUTC  0,0,0           	write char
156:  LDC   0,121(0)        	char 'y'
157:  OUTC  0,0,0           	write char
158:  LDC   0,32(0)         	char ' '
159:  OUTC  0,0,0           	write char
160:  LDC   0,99(0)         	char 'c'
161:  OUTC  0,0,0           	write char
162:  LDC   0,97(0)         	char 'a'
163:  OUTC  0,0,0           	write char
164:  LDC   0,110(0)        	char 'n'
165:  OUTC  0,0,0           	write char
166:  LDC   0,116(0)        	char 't'
167:  OUTC  0,0,0           	write char
168:  LDC   0,105(0)        	char 'i'
169:  OUTC  0,0,0           	write char
170:  LDC   0,100(0)        	char 'd'
171:  OUTC  0,0,0           	write char
172:  LDC   0,97(0)         	char 'a'
173:  OUTC  0,0,0           	write char
174:  LDC   0,100(0)        	char 'd'
175:  OUTC  0,0,0           	write char
176:  LDC   0,32(0)         	char ' '
177:  OUTC  0,0,0           	write char
178:  LDC   0,40(0)         	char '('
179:  OUTC  0,0,0           	write char
180:  LDC   0,45(0)         	char '-'
181:  OUTC  0,0,0           	write char
182:  LDC   0,49(0)         	char '1'
183:  OUTC  0,0,0           	write char
184:  LDC   0,32(0)         	char ' '
185:  OUTC  0,0,0           	write char
186:  LDC   0,45(0)         	char '-'
187:  OUTC  0,0,0           	write char
188:  LDC   0,49(0)         	char '1'
189:  OUTC  0,0,0           	write char
190:  LDC   0,32(0)         	char ' '
191:  OUTC  0,0,0           	write char
192:  LDC   0,102(0)        	char 'f'
193:  OUTC  0,0,0           	write char
194:  LDC   0,105(0)        	char 'i'
195:  OUTC  0,0,0           	write char
196:  LDC   0,110(0)        	char 'n'
197:  OUTC  0,0,0           	write char
198:  LDC   0,41(0)         	char ')'
199:  OUTC  0,0,0           	write char
200:  LDC   0,58(0)         	char ':'
201:  OUTC  0,0,0           	write char
202:  LDC   0,10(0)         	write: salto de línea
203:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> clave
204:  IN    0,0,0           	read int value
205:  ST    0,0(5)          	read: store value in clave
* <- read
* -> read: cin >> cant
206:  IN    0,0,0           	read int value
207:  ST    0,1(5)          	read: store value in cant
* <- read
* -> while
* while: evaluar condición
* -> Op !=
208:  LD    0,0(5)          	load id value: clave
209:  ST    0,0(6)          	op: push left
* -> Op - (unario)
210:  LDC   0,1(0)          	load const 1
211:  LDC   1,0(0)          	op -: ac1 = 0
212:  SUB   0,1,0           	op -: ac = 0 - ac
* <- Op - (unario)
213:  LD    1,0(6)          	op: load left
214:  SUB   0,1,0           	op !=
215:  JNE   0,2(7)          	br if true
216:  LDC   0,0(0)          	false case
217:  LDA   7,1(7)          	unconditional jmp
218:  LDC   0,1(0)          	true case
* <- Op !=
219:  JEQ   0,284(7)        	while: false -> jmp to end
* while: jump to end belongs here
* -> assign: precio
220:  LDC   0,0.0(0)        	load const 0.0
221:  ST    0,12(5)         	assign: store value in precio
* <- assign
* -> if
* -> Op ==
222:  LD    0,0(5)          	load id value: clave
223:  ST    0,0(6)          	op: push left
224:  LDC   0,1(0)          	load const 1
225:  LD    1,0(6)          	op: load left
226:  SUB   0,1,0           	op ==
227:  JEQ   0,2(7)          	br if true
228:  LDC   0,0(0)          	false case
229:  LDA   7,1(7)          	unconditional jmp
230:  LDC   0,1(0)          	true case
* <- Op ==
231:  JEQ   0,9(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: precio
232:  LD    0,7(5)          	load id value: p1
233:  ST    0,12(5)         	assign: store value in precio
* <- assign
* -> assign: b1
* -> Op +
234:  LD    0,2(5)          	load id value: b1
235:  ST    0,0(6)          	op: push left
236:  LD    0,1(5)          	load id value: cant
237:  LD    1,0(6)          	op: load left
238:  ADD   0,1,0           	op +
* <- Op +
239:  ST    0,2(5)          	assign: store value in b1
* <- assign
240:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> if
* -> Op ==
241:  LD    0,0(5)          	load id value: clave
242:  ST    0,0(6)          	op: push left
243:  LDC   0,2(0)          	load const 2
244:  LD    1,0(6)          	op: load left
245:  SUB   0,1,0           	op ==
246:  JEQ   0,2(7)          	br if true
247:  LDC   0,0(0)          	false case
248:  LDA   7,1(7)          	unconditional jmp
249:  LDC   0,1(0)          	true case
* <- Op ==
250:  JEQ   0,9(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: precio
251:  LD    0,8(5)          	load id value: p2
252:  ST    0,12(5)         	assign: store value in precio
* <- assign
* -> assign: b2
* -> Op +
253:  LD    0,3(5)          	load id value: b2
254:  ST    0,0(6)          	op: push left
255:  LD    0,1(5)          	load id value: cant
256:  LD    1,0(6)          	op: load left
257:  ADD   0,1,0           	op +
* <- Op +
258:  ST    0,3(5)          	assign: store value in b2
* <- assign
259:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> if
* -> Op ==
260:  LD    0,0(5)          	load id value: clave
261:  ST    0,0(6)          	op: push left
262:  LDC   0,3(0)          	load const 3
263:  LD    1,0(6)          	op: load left
264:  SUB   0,1,0           	op ==
265:  JEQ   0,2(7)          	br if true
266:  LDC   0,0(0)          	false case
267:  LDA   7,1(7)          	unconditional jmp
268:  LDC   0,1(0)          	true case
* <- Op ==
269:  JEQ   0,9(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: precio
270:  LD    0,9(5)          	load id value: p3
271:  ST    0,12(5)         	assign: store value in precio
* <- assign
* -> assign: b3
* -> Op +
272:  LD    0,4(5)          	load id value: b3
273:  ST    0,0(6)          	op: push left
274:  LD    0,1(5)          	load id value: cant
275:  LD    1,0(6)          	op: load left
276:  ADD   0,1,0           	op +
* <- Op +
277:  ST    0,4(5)          	assign: store value in b3
* <- assign
278:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> if
* -> Op ==
279:  LD    0,0(5)          	load id value: clave
280:  ST    0,0(6)          	op: push left
281:  LDC   0,4(0)          	load const 4
282:  LD    1,0(6)          	op: load left
283:  SUB   0,1,0           	op ==
284:  JEQ   0,2(7)          	br if true
285:  LDC   0,0(0)          	false case
286:  LDA   7,1(7)          	unconditional jmp
287:  LDC   0,1(0)          	true case
* <- Op ==
288:  JEQ   0,9(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: precio
289:  LD    0,10(5)         	load id value: p4
290:  ST    0,12(5)         	assign: store value in precio
* <- assign
* -> assign: b4
* -> Op +
291:  LD    0,5(5)          	load id value: b4
292:  ST    0,0(6)          	op: push left
293:  LD    0,1(5)          	load id value: cant
294:  LD    1,0(6)          	op: load left
295:  ADD   0,1,0           	op +
* <- Op +
296:  ST    0,5(5)          	assign: store value in b4
* <- assign
297:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> if
* -> Op ==
298:  LD    0,0(5)          	load id value: clave
299:  ST    0,0(6)          	op: push left
300:  LDC   0,5(0)          	load const 5
301:  LD    1,0(6)          	op: load left
302:  SUB   0,1,0           	op ==
303:  JEQ   0,2(7)          	br if true
304:  LDC   0,0(0)          	false case
305:  LDA   7,1(7)          	unconditional jmp
306:  LDC   0,1(0)          	true case
* <- Op ==
307:  JEQ   0,9(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: precio
308:  LD    0,11(5)         	load id value: p5
309:  ST    0,12(5)         	assign: store value in precio
* <- assign
* -> assign: b5
* -> Op +
310:  LD    0,6(5)          	load id value: b5
311:  ST    0,0(6)          	op: push left
312:  LD    0,1(5)          	load id value: cant
313:  LD    1,0(6)          	op: load left
314:  ADD   0,1,0           	op +
* <- Op +
315:  ST    0,6(5)          	assign: store value in b5
* <- assign
316:  LDA   7,0(7)          	jmp to end
* if: jump to end belongs here
* <- if
* -> assign: importe
* -> Op *
317:  LD    0,1(5)          	load id value: cant
318:  LDC   1,1.0(0)        	conversión implícita int→float
319:  MUL   0,0,1           	ac = ac * 1.0
320:  ST    0,0(6)          	op: push left
321:  LD    0,12(5)         	load id value: precio
322:  LD    1,0(6)          	op: load left
323:  MUL   0,1,0           	op *
* <- Op *
324:  ST    0,13(5)         	assign: store value in importe
* <- assign
* -> write: cout
* write string "Venta: clave "
325:  LDC   0,86(0)         	char 'V'
326:  OUTC  0,0,0           	write char
327:  LDC   0,101(0)        	char 'e'
328:  OUTC  0,0,0           	write char
329:  LDC   0,110(0)        	char 'n'
330:  OUTC  0,0,0           	write char
331:  LDC   0,116(0)        	char 't'
332:  OUTC  0,0,0           	write char
333:  LDC   0,97(0)         	char 'a'
334:  OUTC  0,0,0           	write char
335:  LDC   0,58(0)         	char ':'
336:  OUTC  0,0,0           	write char
337:  LDC   0,32(0)         	char ' '
338:  OUTC  0,0,0           	write char
339:  LDC   0,99(0)         	char 'c'
340:  OUTC  0,0,0           	write char
341:  LDC   0,108(0)        	char 'l'
342:  OUTC  0,0,0           	write char
343:  LDC   0,97(0)         	char 'a'
344:  OUTC  0,0,0           	write char
345:  LDC   0,118(0)        	char 'v'
346:  OUTC  0,0,0           	write char
347:  LDC   0,101(0)        	char 'e'
348:  OUTC  0,0,0           	write char
349:  LDC   0,32(0)         	char ' '
350:  OUTC  0,0,0           	write char
351:  LD    0,0(5)          	load id value: clave
352:  OUT   0,0,0           	write ac
* write string ", cantidad "
353:  LDC   0,44(0)         	char ','
354:  OUTC  0,0,0           	write char
355:  LDC   0,32(0)         	char ' '
356:  OUTC  0,0,0           	write char
357:  LDC   0,99(0)         	char 'c'
358:  OUTC  0,0,0           	write char
359:  LDC   0,97(0)         	char 'a'
360:  OUTC  0,0,0           	write char
361:  LDC   0,110(0)        	char 'n'
362:  OUTC  0,0,0           	write char
363:  LDC   0,116(0)        	char 't'
364:  OUTC  0,0,0           	write char
365:  LDC   0,105(0)        	char 'i'
366:  OUTC  0,0,0           	write char
367:  LDC   0,100(0)        	char 'd'
368:  OUTC  0,0,0           	write char
369:  LDC   0,97(0)         	char 'a'
370:  OUTC  0,0,0           	write char
371:  LDC   0,100(0)        	char 'd'
372:  OUTC  0,0,0           	write char
373:  LDC   0,32(0)         	char ' '
374:  OUTC  0,0,0           	write char
375:  LD    0,1(5)          	load id value: cant
376:  OUT   0,0,0           	write ac
* write string ", importe $"
377:  LDC   0,44(0)         	char ','
378:  OUTC  0,0,0           	write char
379:  LDC   0,32(0)         	char ' '
380:  OUTC  0,0,0           	write char
381:  LDC   0,105(0)        	char 'i'
382:  OUTC  0,0,0           	write char
383:  LDC   0,109(0)        	char 'm'
384:  OUTC  0,0,0           	write char
385:  LDC   0,112(0)        	char 'p'
386:  OUTC  0,0,0           	write char
387:  LDC   0,111(0)        	char 'o'
388:  OUTC  0,0,0           	write char
389:  LDC   0,114(0)        	char 'r'
390:  OUTC  0,0,0           	write char
391:  LDC   0,116(0)        	char 't'
392:  OUTC  0,0,0           	write char
393:  LDC   0,101(0)        	char 'e'
394:  OUTC  0,0,0           	write char
395:  LDC   0,32(0)         	char ' '
396:  OUTC  0,0,0           	write char
397:  LDC   0,36(0)         	char '$'
398:  OUTC  0,0,0           	write char
399:  LD    0,13(5)         	load id value: importe
400:  OUT   0,0,0           	write ac
401:  LDC   0,10(0)         	write: salto de línea
402:  OUTC  0,0,0           	write: '\n'
* <- write
* -> assign: total
* -> Op +
403:  LD    0,14(5)         	load id value: total
404:  ST    0,0(6)          	op: push left
405:  LD    0,13(5)         	load id value: importe
406:  LD    1,0(6)          	op: load left
407:  ADD   0,1,0           	op +
* <- Op +
408:  ST    0,14(5)         	assign: store value in total
* <- assign
* -> write: cout
* write string "Ingrese clave (1..5) y cantidad (-1 -1 fin):"
409:  LDC   0,73(0)         	char 'I'
410:  OUTC  0,0,0           	write char
411:  LDC   0,110(0)        	char 'n'
412:  OUTC  0,0,0           	write char
413:  LDC   0,103(0)        	char 'g'
414:  OUTC  0,0,0           	write char
415:  LDC   0,114(0)        	char 'r'
416:  OUTC  0,0,0           	write char
417:  LDC   0,101(0)        	char 'e'
418:  OUTC  0,0,0           	write char
419:  LDC   0,115(0)        	char 's'
420:  OUTC  0,0,0           	write char
421:  LDC   0,101(0)        	char 'e'
422:  OUTC  0,0,0           	write char
423:  LDC   0,32(0)         	char ' '
424:  OUTC  0,0,0           	write char
425:  LDC   0,99(0)         	char 'c'
426:  OUTC  0,0,0           	write char
427:  LDC   0,108(0)        	char 'l'
428:  OUTC  0,0,0           	write char
429:  LDC   0,97(0)         	char 'a'
430:  OUTC  0,0,0           	write char
431:  LDC   0,118(0)        	char 'v'
432:  OUTC  0,0,0           	write char
433:  LDC   0,101(0)        	char 'e'
434:  OUTC  0,0,0           	write char
435:  LDC   0,32(0)         	char ' '
436:  OUTC  0,0,0           	write char
437:  LDC   0,40(0)         	char '('
438:  OUTC  0,0,0           	write char
439:  LDC   0,49(0)         	char '1'
440:  OUTC  0,0,0           	write char
441:  LDC   0,46(0)         	char '.'
442:  OUTC  0,0,0           	write char
443:  LDC   0,46(0)         	char '.'
444:  OUTC  0,0,0           	write char
445:  LDC   0,53(0)         	char '5'
446:  OUTC  0,0,0           	write char
447:  LDC   0,41(0)         	char ')'
448:  OUTC  0,0,0           	write char
449:  LDC   0,32(0)         	char ' '
450:  OUTC  0,0,0           	write char
451:  LDC   0,121(0)        	char 'y'
452:  OUTC  0,0,0           	write char
453:  LDC   0,32(0)         	char ' '
454:  OUTC  0,0,0           	write char
455:  LDC   0,99(0)         	char 'c'
456:  OUTC  0,0,0           	write char
457:  LDC   0,97(0)         	char 'a'
458:  OUTC  0,0,0           	write char
459:  LDC   0,110(0)        	char 'n'
460:  OUTC  0,0,0           	write char
461:  LDC   0,116(0)        	char 't'
462:  OUTC  0,0,0           	write char
463:  LDC   0,105(0)        	char 'i'
464:  OUTC  0,0,0           	write char
465:  LDC   0,100(0)        	char 'd'
466:  OUTC  0,0,0           	write char
467:  LDC   0,97(0)         	char 'a'
468:  OUTC  0,0,0           	write char
469:  LDC   0,100(0)        	char 'd'
470:  OUTC  0,0,0           	write char
471:  LDC   0,32(0)         	char ' '
472:  OUTC  0,0,0           	write char
473:  LDC   0,40(0)         	char '('
474:  OUTC  0,0,0           	write char
475:  LDC   0,45(0)         	char '-'
476:  OUTC  0,0,0           	write char
477:  LDC   0,49(0)         	char '1'
478:  OUTC  0,0,0           	write char
479:  LDC   0,32(0)         	char ' '
480:  OUTC  0,0,0           	write char
481:  LDC   0,45(0)         	char '-'
482:  OUTC  0,0,0           	write char
483:  LDC   0,49(0)         	char '1'
484:  OUTC  0,0,0           	write char
485:  LDC   0,32(0)         	char ' '
486:  OUTC  0,0,0           	write char
487:  LDC   0,102(0)        	char 'f'
488:  OUTC  0,0,0           	write char
489:  LDC   0,105(0)        	char 'i'
490:  OUTC  0,0,0           	write char
491:  LDC   0,110(0)        	char 'n'
492:  OUTC  0,0,0           	write char
493:  LDC   0,41(0)         	char ')'
494:  OUTC  0,0,0           	write char
495:  LDC   0,58(0)         	char ':'
496:  OUTC  0,0,0           	write char
497:  LDC   0,10(0)         	write: salto de línea
498:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> clave
499:  IN    0,0,0           	read int value
500:  ST    0,0(5)          	read: store value in clave
* <- read
* -> read: cin >> cant
501:  IN    0,0,0           	read int value
502:  ST    0,1(5)          	read: store value in cant
* <- read
503:  LDA   7,-296(7)       	while: jmp back to condition
* <- while
* -> write: cout
* write string "Boletos localidad 1: "
504:  LDC   0,66(0)         	char 'B'
505:  OUTC  0,0,0           	write char
506:  LDC   0,111(0)        	char 'o'
507:  OUTC  0,0,0           	write char
508:  LDC   0,108(0)        	char 'l'
509:  OUTC  0,0,0           	write char
510:  LDC   0,101(0)        	char 'e'
511:  OUTC  0,0,0           	write char
512:  LDC   0,116(0)        	char 't'
513:  OUTC  0,0,0           	write char
514:  LDC   0,111(0)        	char 'o'
515:  OUTC  0,0,0           	write char
516:  LDC   0,115(0)        	char 's'
517:  OUTC  0,0,0           	write char
518:  LDC   0,32(0)         	char ' '
519:  OUTC  0,0,0           	write char
520:  LDC   0,108(0)        	char 'l'
521:  OUTC  0,0,0           	write char
522:  LDC   0,111(0)        	char 'o'
523:  OUTC  0,0,0           	write char
524:  LDC   0,99(0)         	char 'c'
525:  OUTC  0,0,0           	write char
526:  LDC   0,97(0)         	char 'a'
527:  OUTC  0,0,0           	write char
528:  LDC   0,108(0)        	char 'l'
529:  OUTC  0,0,0           	write char
530:  LDC   0,105(0)        	char 'i'
531:  OUTC  0,0,0           	write char
532:  LDC   0,100(0)        	char 'd'
533:  OUTC  0,0,0           	write char
534:  LDC   0,97(0)         	char 'a'
535:  OUTC  0,0,0           	write char
536:  LDC   0,100(0)        	char 'd'
537:  OUTC  0,0,0           	write char
538:  LDC   0,32(0)         	char ' '
539:  OUTC  0,0,0           	write char
540:  LDC   0,49(0)         	char '1'
541:  OUTC  0,0,0           	write char
542:  LDC   0,58(0)         	char ':'
543:  OUTC  0,0,0           	write char
544:  LDC   0,32(0)         	char ' '
545:  OUTC  0,0,0           	write char
546:  LD    0,2(5)          	load id value: b1
547:  OUT   0,0,0           	write ac
548:  LDC   0,10(0)         	write: salto de línea
549:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Boletos localidad 2: "
550:  LDC   0,66(0)         	char 'B'
551:  OUTC  0,0,0           	write char
552:  LDC   0,111(0)        	char 'o'
553:  OUTC  0,0,0           	write char
554:  LDC   0,108(0)        	char 'l'
555:  OUTC  0,0,0           	write char
556:  LDC   0,101(0)        	char 'e'
557:  OUTC  0,0,0           	write char
558:  LDC   0,116(0)        	char 't'
559:  OUTC  0,0,0           	write char
560:  LDC   0,111(0)        	char 'o'
561:  OUTC  0,0,0           	write char
562:  LDC   0,115(0)        	char 's'
563:  OUTC  0,0,0           	write char
564:  LDC   0,32(0)         	char ' '
565:  OUTC  0,0,0           	write char
566:  LDC   0,108(0)        	char 'l'
567:  OUTC  0,0,0           	write char
568:  LDC   0,111(0)        	char 'o'
569:  OUTC  0,0,0           	write char
570:  LDC   0,99(0)         	char 'c'
571:  OUTC  0,0,0           	write char
572:  LDC   0,97(0)         	char 'a'
573:  OUTC  0,0,0           	write char
574:  LDC   0,108(0)        	char 'l'
575:  OUTC  0,0,0           	write char
576:  LDC   0,105(0)        	char 'i'
577:  OUTC  0,0,0           	write char
578:  LDC   0,100(0)        	char 'd'
579:  OUTC  0,0,0           	write char
580:  LDC   0,97(0)         	char 'a'
581:  OUTC  0,0,0           	write char
582:  LDC   0,100(0)        	char 'd'
583:  OUTC  0,0,0           	write char
584:  LDC   0,32(0)         	char ' '
585:  OUTC  0,0,0           	write char
586:  LDC   0,50(0)         	char '2'
587:  OUTC  0,0,0           	write char
588:  LDC   0,58(0)         	char ':'
589:  OUTC  0,0,0           	write char
590:  LDC   0,32(0)         	char ' '
591:  OUTC  0,0,0           	write char
592:  LD    0,3(5)          	load id value: b2
593:  OUT   0,0,0           	write ac
594:  LDC   0,10(0)         	write: salto de línea
595:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Boletos localidad 3: "
596:  LDC   0,66(0)         	char 'B'
597:  OUTC  0,0,0           	write char
598:  LDC   0,111(0)        	char 'o'
599:  OUTC  0,0,0           	write char
600:  LDC   0,108(0)        	char 'l'
601:  OUTC  0,0,0           	write char
602:  LDC   0,101(0)        	char 'e'
603:  OUTC  0,0,0           	write char
604:  LDC   0,116(0)        	char 't'
605:  OUTC  0,0,0           	write char
606:  LDC   0,111(0)        	char 'o'
607:  OUTC  0,0,0           	write char
608:  LDC   0,115(0)        	char 's'
609:  OUTC  0,0,0           	write char
610:  LDC   0,32(0)         	char ' '
611:  OUTC  0,0,0           	write char
612:  LDC   0,108(0)        	char 'l'
613:  OUTC  0,0,0           	write char
614:  LDC   0,111(0)        	char 'o'
615:  OUTC  0,0,0           	write char
616:  LDC   0,99(0)         	char 'c'
617:  OUTC  0,0,0           	write char
618:  LDC   0,97(0)         	char 'a'
619:  OUTC  0,0,0           	write char
620:  LDC   0,108(0)        	char 'l'
621:  OUTC  0,0,0           	write char
622:  LDC   0,105(0)        	char 'i'
623:  OUTC  0,0,0           	write char
624:  LDC   0,100(0)        	char 'd'
625:  OUTC  0,0,0           	write char
626:  LDC   0,97(0)         	char 'a'
627:  OUTC  0,0,0           	write char
628:  LDC   0,100(0)        	char 'd'
629:  OUTC  0,0,0           	write char
630:  LDC   0,32(0)         	char ' '
631:  OUTC  0,0,0           	write char
632:  LDC   0,51(0)         	char '3'
633:  OUTC  0,0,0           	write char
634:  LDC   0,58(0)         	char ':'
635:  OUTC  0,0,0           	write char
636:  LDC   0,32(0)         	char ' '
637:  OUTC  0,0,0           	write char
638:  LD    0,4(5)          	load id value: b3
639:  OUT   0,0,0           	write ac
640:  LDC   0,10(0)         	write: salto de línea
641:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Boletos localidad 4: "
642:  LDC   0,66(0)         	char 'B'
643:  OUTC  0,0,0           	write char
644:  LDC   0,111(0)        	char 'o'
645:  OUTC  0,0,0           	write char
646:  LDC   0,108(0)        	char 'l'
647:  OUTC  0,0,0           	write char
648:  LDC   0,101(0)        	char 'e'
649:  OUTC  0,0,0           	write char
650:  LDC   0,116(0)        	char 't'
651:  OUTC  0,0,0           	write char
652:  LDC   0,111(0)        	char 'o'
653:  OUTC  0,0,0           	write char
654:  LDC   0,115(0)        	char 's'
655:  OUTC  0,0,0           	write char
656:  LDC   0,32(0)         	char ' '
657:  OUTC  0,0,0           	write char
658:  LDC   0,108(0)        	char 'l'
659:  OUTC  0,0,0           	write char
660:  LDC   0,111(0)        	char 'o'
661:  OUTC  0,0,0           	write char
662:  LDC   0,99(0)         	char 'c'
663:  OUTC  0,0,0           	write char
664:  LDC   0,97(0)         	char 'a'
665:  OUTC  0,0,0           	write char
666:  LDC   0,108(0)        	char 'l'
667:  OUTC  0,0,0           	write char
668:  LDC   0,105(0)        	char 'i'
669:  OUTC  0,0,0           	write char
670:  LDC   0,100(0)        	char 'd'
671:  OUTC  0,0,0           	write char
672:  LDC   0,97(0)         	char 'a'
673:  OUTC  0,0,0           	write char
674:  LDC   0,100(0)        	char 'd'
675:  OUTC  0,0,0           	write char
676:  LDC   0,32(0)         	char ' '
677:  OUTC  0,0,0           	write char
678:  LDC   0,52(0)         	char '4'
679:  OUTC  0,0,0           	write char
680:  LDC   0,58(0)         	char ':'
681:  OUTC  0,0,0           	write char
682:  LDC   0,32(0)         	char ' '
683:  OUTC  0,0,0           	write char
684:  LD    0,5(5)          	load id value: b4
685:  OUT   0,0,0           	write ac
686:  LDC   0,10(0)         	write: salto de línea
687:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Boletos localidad 5: "
688:  LDC   0,66(0)         	char 'B'
689:  OUTC  0,0,0           	write char
690:  LDC   0,111(0)        	char 'o'
691:  OUTC  0,0,0           	write char
692:  LDC   0,108(0)        	char 'l'
693:  OUTC  0,0,0           	write char
694:  LDC   0,101(0)        	char 'e'
695:  OUTC  0,0,0           	write char
696:  LDC   0,116(0)        	char 't'
697:  OUTC  0,0,0           	write char
698:  LDC   0,111(0)        	char 'o'
699:  OUTC  0,0,0           	write char
700:  LDC   0,115(0)        	char 's'
701:  OUTC  0,0,0           	write char
702:  LDC   0,32(0)         	char ' '
703:  OUTC  0,0,0           	write char
704:  LDC   0,108(0)        	char 'l'
705:  OUTC  0,0,0           	write char
706:  LDC   0,111(0)        	char 'o'
707:  OUTC  0,0,0           	write char
708:  LDC   0,99(0)         	char 'c'
709:  OUTC  0,0,0           	write char
710:  LDC   0,97(0)         	char 'a'
711:  OUTC  0,0,0           	write char
712:  LDC   0,108(0)        	char 'l'
713:  OUTC  0,0,0           	write char
714:  LDC   0,105(0)        	char 'i'
715:  OUTC  0,0,0           	write char
716:  LDC   0,100(0)        	char 'd'
717:  OUTC  0,0,0           	write char
718:  LDC   0,97(0)         	char 'a'
719:  OUTC  0,0,0           	write char
720:  LDC   0,100(0)        	char 'd'
721:  OUTC  0,0,0           	write char
722:  LDC   0,32(0)         	char ' '
723:  OUTC  0,0,0           	write char
724:  LDC   0,53(0)         	char '5'
725:  OUTC  0,0,0           	write char
726:  LDC   0,58(0)         	char ':'
727:  OUTC  0,0,0           	write char
728:  LDC   0,32(0)         	char ' '
729:  OUTC  0,0,0           	write char
730:  LD    0,6(5)          	load id value: b5
731:  OUT   0,0,0           	write ac
732:  LDC   0,10(0)         	write: salto de línea
733:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Recaudacion total: $"
734:  LDC   0,82(0)         	char 'R'
735:  OUTC  0,0,0           	write char
736:  LDC   0,101(0)        	char 'e'
737:  OUTC  0,0,0           	write char
738:  LDC   0,99(0)         	char 'c'
739:  OUTC  0,0,0           	write char
740:  LDC   0,97(0)         	char 'a'
741:  OUTC  0,0,0           	write char
742:  LDC   0,117(0)        	char 'u'
743:  OUTC  0,0,0           	write char
744:  LDC   0,100(0)        	char 'd'
745:  OUTC  0,0,0           	write char
746:  LDC   0,97(0)         	char 'a'
747:  OUTC  0,0,0           	write char
748:  LDC   0,99(0)         	char 'c'
749:  OUTC  0,0,0           	write char
750:  LDC   0,105(0)        	char 'i'
751:  OUTC  0,0,0           	write char
752:  LDC   0,111(0)        	char 'o'
753:  OUTC  0,0,0           	write char
754:  LDC   0,110(0)        	char 'n'
755:  OUTC  0,0,0           	write char
756:  LDC   0,32(0)         	char ' '
757:  OUTC  0,0,0           	write char
758:  LDC   0,116(0)        	char 't'
759:  OUTC  0,0,0           	write char
760:  LDC   0,111(0)        	char 'o'
761:  OUTC  0,0,0           	write char
762:  LDC   0,116(0)        	char 't'
763:  OUTC  0,0,0           	write char
764:  LDC   0,97(0)         	char 'a'
765:  OUTC  0,0,0           	write char
766:  LDC   0,108(0)        	char 'l'
767:  OUTC  0,0,0           	write char
768:  LDC   0,58(0)         	char ':'
769:  OUTC  0,0,0           	write char
770:  LDC   0,32(0)         	char ' '
771:  OUTC  0,0,0           	write char
772:  LDC   0,36(0)         	char '$'
773:  OUTC  0,0,0           	write char
774:  LD    0,14(5)         	load id value: total
775:  OUT   0,0,0           	write ac
776:  LDC   0,10(0)         	write: salto de línea
777:  OUTC  0,0,0           	write: '\n'
* <- write
* End of execution.
778:  HALT  0,0,0
