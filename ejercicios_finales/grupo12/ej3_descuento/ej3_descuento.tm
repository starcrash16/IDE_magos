* Compilación a código TM
* Archivo: ej3_descuento.tm
* Variables (st_lookup): monto->0(gp), desc->1(gp), monto_desc->2(gp), pagar->3(gp)
* Standard prelude:
  0:  LD    6,0(0)          	load maxaddress from location 0
  1:  ST    0,0(0)          	clear location 0
* End of standard prelude.
  2:  LDC   0,0.0(0)        	float monto = 0.0
  3:  ST    0,0(5)          	inicializar: monto
  4:  LDC   0,0.0(0)        	float desc = 0.0
  5:  ST    0,1(5)          	inicializar: desc
  6:  LDC   0,0.0(0)        	float monto_desc = 0.0
  7:  ST    0,2(5)          	inicializar: monto_desc
  8:  LDC   0,0.0(0)        	float pagar = 0.0
  9:  ST    0,3(5)          	inicializar: pagar
* -> write: cout
* write string "Ingrese el monto de la compra ($):"
 10:  LDC   0,73(0)         	char 'I'
 11:  OUTC  0,0,0           	write char
 12:  LDC   0,110(0)        	char 'n'
 13:  OUTC  0,0,0           	write char
 14:  LDC   0,103(0)        	char 'g'
 15:  OUTC  0,0,0           	write char
 16:  LDC   0,114(0)        	char 'r'
 17:  OUTC  0,0,0           	write char
 18:  LDC   0,101(0)        	char 'e'
 19:  OUTC  0,0,0           	write char
 20:  LDC   0,115(0)        	char 's'
 21:  OUTC  0,0,0           	write char
 22:  LDC   0,101(0)        	char 'e'
 23:  OUTC  0,0,0           	write char
 24:  LDC   0,32(0)         	char ' '
 25:  OUTC  0,0,0           	write char
 26:  LDC   0,101(0)        	char 'e'
 27:  OUTC  0,0,0           	write char
 28:  LDC   0,108(0)        	char 'l'
 29:  OUTC  0,0,0           	write char
 30:  LDC   0,32(0)         	char ' '
 31:  OUTC  0,0,0           	write char
 32:  LDC   0,109(0)        	char 'm'
 33:  OUTC  0,0,0           	write char
 34:  LDC   0,111(0)        	char 'o'
 35:  OUTC  0,0,0           	write char
 36:  LDC   0,110(0)        	char 'n'
 37:  OUTC  0,0,0           	write char
 38:  LDC   0,116(0)        	char 't'
 39:  OUTC  0,0,0           	write char
 40:  LDC   0,111(0)        	char 'o'
 41:  OUTC  0,0,0           	write char
 42:  LDC   0,32(0)         	char ' '
 43:  OUTC  0,0,0           	write char
 44:  LDC   0,100(0)        	char 'd'
 45:  OUTC  0,0,0           	write char
 46:  LDC   0,101(0)        	char 'e'
 47:  OUTC  0,0,0           	write char
 48:  LDC   0,32(0)         	char ' '
 49:  OUTC  0,0,0           	write char
 50:  LDC   0,108(0)        	char 'l'
 51:  OUTC  0,0,0           	write char
 52:  LDC   0,97(0)         	char 'a'
 53:  OUTC  0,0,0           	write char
 54:  LDC   0,32(0)         	char ' '
 55:  OUTC  0,0,0           	write char
 56:  LDC   0,99(0)         	char 'c'
 57:  OUTC  0,0,0           	write char
 58:  LDC   0,111(0)        	char 'o'
 59:  OUTC  0,0,0           	write char
 60:  LDC   0,109(0)        	char 'm'
 61:  OUTC  0,0,0           	write char
 62:  LDC   0,112(0)        	char 'p'
 63:  OUTC  0,0,0           	write char
 64:  LDC   0,114(0)        	char 'r'
 65:  OUTC  0,0,0           	write char
 66:  LDC   0,97(0)         	char 'a'
 67:  OUTC  0,0,0           	write char
 68:  LDC   0,32(0)         	char ' '
 69:  OUTC  0,0,0           	write char
 70:  LDC   0,40(0)         	char '('
 71:  OUTC  0,0,0           	write char
 72:  LDC   0,36(0)         	char '$'
 73:  OUTC  0,0,0           	write char
 74:  LDC   0,41(0)         	char ')'
 75:  OUTC  0,0,0           	write char
 76:  LDC   0,58(0)         	char ':'
 77:  OUTC  0,0,0           	write char
 78:  LDC   0,10(0)         	write: salto de línea
 79:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> monto
 80:  IN    0,0,0           	read float value
 81:  LDC   1,1.0(0)        	read: valor leído como float
 82:  MUL   0,0,1           	ac = ac * 1.0
 83:  ST    0,0(5)          	read: store value in monto
* <- read
* -> if
* -> Op <
 84:  LD    0,0(5)          	load id value: monto
 85:  ST    0,0(6)          	op: push left
 86:  LDC   0,500(0)        	load const 500
 87:  LDC   1,1.0(0)        	conversión implícita int→float
 88:  MUL   0,0,1           	ac = ac * 1.0
 89:  LD    1,0(6)          	op: load left
 90:  SUB   0,1,0           	op <
 91:  JLT   0,2(7)          	br if true
 92:  LDC   0,0(0)          	false case
 93:  LDA   7,1(7)          	unconditional jmp
 94:  LDC   0,1(0)          	true case
* <- Op <
 95:  JEQ   0,5(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: desc
 96:  LDC   0,0(0)          	load const 0
 97:  LDC   1,1.0(0)        	conversión implícita int→float
 98:  MUL   0,0,1           	ac = ac * 1.0
 99:  ST    0,1(5)          	assign: store value in desc
* <- assign
100:  LDA   7,47(7)         	jmp to end
* if: jump to end belongs here
* -> if
* -> Op <=
101:  LD    0,0(5)          	load id value: monto
102:  ST    0,0(6)          	op: push left
103:  LDC   0,1000(0)       	load const 1000
104:  LDC   1,1.0(0)        	conversión implícita int→float
105:  MUL   0,0,1           	ac = ac * 1.0
106:  LD    1,0(6)          	op: load left
107:  SUB   0,1,0           	op <=
108:  JLE   0,2(7)          	br if true
109:  LDC   0,0(0)          	false case
110:  LDA   7,1(7)          	unconditional jmp
111:  LDC   0,1(0)          	true case
* <- Op <=
112:  JEQ   0,3(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: desc
113:  LDC   0,0.05(0)       	load const 0.05
114:  ST    0,1(5)          	assign: store value in desc
* <- assign
115:  LDA   7,32(7)         	jmp to end
* if: jump to end belongs here
* -> if
* -> Op <=
116:  LD    0,0(5)          	load id value: monto
117:  ST    0,0(6)          	op: push left
118:  LDC   0,7000(0)       	load const 7000
119:  LDC   1,1.0(0)        	conversión implícita int→float
120:  MUL   0,0,1           	ac = ac * 1.0
121:  LD    1,0(6)          	op: load left
122:  SUB   0,1,0           	op <=
123:  JLE   0,2(7)          	br if true
124:  LDC   0,0(0)          	false case
125:  LDA   7,1(7)          	unconditional jmp
126:  LDC   0,1(0)          	true case
* <- Op <=
127:  JEQ   0,3(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: desc
128:  LDC   0,0.11(0)       	load const 0.11
129:  ST    0,1(5)          	assign: store value in desc
* <- assign
130:  LDA   7,17(7)         	jmp to end
* if: jump to end belongs here
* -> if
* -> Op <=
131:  LD    0,0(5)          	load id value: monto
132:  ST    0,0(6)          	op: push left
133:  LDC   0,15000(0)      	load const 15000
134:  LDC   1,1.0(0)        	conversión implícita int→float
135:  MUL   0,0,1           	ac = ac * 1.0
136:  LD    1,0(6)          	op: load left
137:  SUB   0,1,0           	op <=
138:  JLE   0,2(7)          	br if true
139:  LDC   0,0(0)          	false case
140:  LDA   7,1(7)          	unconditional jmp
141:  LDC   0,1(0)          	true case
* <- Op <=
142:  JEQ   0,3(7)          	if: jmp to else
* if: jump to else belongs here
* -> assign: desc
143:  LDC   0,0.18(0)       	load const 0.18
144:  ST    0,1(5)          	assign: store value in desc
* <- assign
145:  LDA   7,2(7)          	jmp to end
* if: jump to end belongs here
* -> assign: desc
146:  LDC   0,0.25(0)       	load const 0.25
147:  ST    0,1(5)          	assign: store value in desc
* <- assign
* <- if
* <- if
* <- if
* <- if
* -> assign: monto_desc
* -> Op *
148:  LD    0,0(5)          	load id value: monto
149:  ST    0,0(6)          	op: push left
150:  LD    0,1(5)          	load id value: desc
151:  LD    1,0(6)          	op: load left
152:  MUL   0,1,0           	op *
* <- Op *
153:  ST    0,2(5)          	assign: store value in monto_desc
* <- assign
* -> assign: pagar
* -> Op -
154:  LD    0,0(5)          	load id value: monto
155:  ST    0,0(6)          	op: push left
156:  LD    0,2(5)          	load id value: monto_desc
157:  LD    1,0(6)          	op: load left
158:  SUB   0,1,0           	op -
* <- Op -
159:  ST    0,3(5)          	assign: store value in pagar
* <- assign
* -> write: cout
* write string "Monto de la compra: $"
160:  LDC   0,77(0)         	char 'M'
161:  OUTC  0,0,0           	write char
162:  LDC   0,111(0)        	char 'o'
163:  OUTC  0,0,0           	write char
164:  LDC   0,110(0)        	char 'n'
165:  OUTC  0,0,0           	write char
166:  LDC   0,116(0)        	char 't'
167:  OUTC  0,0,0           	write char
168:  LDC   0,111(0)        	char 'o'
169:  OUTC  0,0,0           	write char
170:  LDC   0,32(0)         	char ' '
171:  OUTC  0,0,0           	write char
172:  LDC   0,100(0)        	char 'd'
173:  OUTC  0,0,0           	write char
174:  LDC   0,101(0)        	char 'e'
175:  OUTC  0,0,0           	write char
176:  LDC   0,32(0)         	char ' '
177:  OUTC  0,0,0           	write char
178:  LDC   0,108(0)        	char 'l'
179:  OUTC  0,0,0           	write char
180:  LDC   0,97(0)         	char 'a'
181:  OUTC  0,0,0           	write char
182:  LDC   0,32(0)         	char ' '
183:  OUTC  0,0,0           	write char
184:  LDC   0,99(0)         	char 'c'
185:  OUTC  0,0,0           	write char
186:  LDC   0,111(0)        	char 'o'
187:  OUTC  0,0,0           	write char
188:  LDC   0,109(0)        	char 'm'
189:  OUTC  0,0,0           	write char
190:  LDC   0,112(0)        	char 'p'
191:  OUTC  0,0,0           	write char
192:  LDC   0,114(0)        	char 'r'
193:  OUTC  0,0,0           	write char
194:  LDC   0,97(0)         	char 'a'
195:  OUTC  0,0,0           	write char
196:  LDC   0,58(0)         	char ':'
197:  OUTC  0,0,0           	write char
198:  LDC   0,32(0)         	char ' '
199:  OUTC  0,0,0           	write char
200:  LDC   0,36(0)         	char '$'
201:  OUTC  0,0,0           	write char
202:  LD    0,0(5)          	load id value: monto
203:  OUT   0,0,0           	write ac
204:  LDC   0,10(0)         	write: salto de línea
205:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Descuento aplicado ("
206:  LDC   0,68(0)         	char 'D'
207:  OUTC  0,0,0           	write char
208:  LDC   0,101(0)        	char 'e'
209:  OUTC  0,0,0           	write char
210:  LDC   0,115(0)        	char 's'
211:  OUTC  0,0,0           	write char
212:  LDC   0,99(0)         	char 'c'
213:  OUTC  0,0,0           	write char
214:  LDC   0,117(0)        	char 'u'
215:  OUTC  0,0,0           	write char
216:  LDC   0,101(0)        	char 'e'
217:  OUTC  0,0,0           	write char
218:  LDC   0,110(0)        	char 'n'
219:  OUTC  0,0,0           	write char
220:  LDC   0,116(0)        	char 't'
221:  OUTC  0,0,0           	write char
222:  LDC   0,111(0)        	char 'o'
223:  OUTC  0,0,0           	write char
224:  LDC   0,32(0)         	char ' '
225:  OUTC  0,0,0           	write char
226:  LDC   0,97(0)         	char 'a'
227:  OUTC  0,0,0           	write char
228:  LDC   0,112(0)        	char 'p'
229:  OUTC  0,0,0           	write char
230:  LDC   0,108(0)        	char 'l'
231:  OUTC  0,0,0           	write char
232:  LDC   0,105(0)        	char 'i'
233:  OUTC  0,0,0           	write char
234:  LDC   0,99(0)         	char 'c'
235:  OUTC  0,0,0           	write char
236:  LDC   0,97(0)         	char 'a'
237:  OUTC  0,0,0           	write char
238:  LDC   0,100(0)        	char 'd'
239:  OUTC  0,0,0           	write char
240:  LDC   0,111(0)        	char 'o'
241:  OUTC  0,0,0           	write char
242:  LDC   0,32(0)         	char ' '
243:  OUTC  0,0,0           	write char
244:  LDC   0,40(0)         	char '('
245:  OUTC  0,0,0           	write char
* -> Op *
246:  LD    0,1(5)          	load id value: desc
247:  ST    0,0(6)          	op: push left
248:  LDC   0,100(0)        	load const 100
249:  LDC   1,1.0(0)        	conversión implícita int→float
250:  MUL   0,0,1           	ac = ac * 1.0
251:  LD    1,0(6)          	op: load left
252:  MUL   0,1,0           	op *
* <- Op *
253:  OUT   0,0,0           	write ac
* write string "%): $"
254:  LDC   0,37(0)         	char '%'
255:  OUTC  0,0,0           	write char
256:  LDC   0,41(0)         	char ')'
257:  OUTC  0,0,0           	write char
258:  LDC   0,58(0)         	char ':'
259:  OUTC  0,0,0           	write char
260:  LDC   0,32(0)         	char ' '
261:  OUTC  0,0,0           	write char
262:  LDC   0,36(0)         	char '$'
263:  OUTC  0,0,0           	write char
264:  LD    0,2(5)          	load id value: monto_desc
265:  OUT   0,0,0           	write ac
266:  LDC   0,10(0)         	write: salto de línea
267:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Total a pagar: $"
268:  LDC   0,84(0)         	char 'T'
269:  OUTC  0,0,0           	write char
270:  LDC   0,111(0)        	char 'o'
271:  OUTC  0,0,0           	write char
272:  LDC   0,116(0)        	char 't'
273:  OUTC  0,0,0           	write char
274:  LDC   0,97(0)         	char 'a'
275:  OUTC  0,0,0           	write char
276:  LDC   0,108(0)        	char 'l'
277:  OUTC  0,0,0           	write char
278:  LDC   0,32(0)         	char ' '
279:  OUTC  0,0,0           	write char
280:  LDC   0,97(0)         	char 'a'
281:  OUTC  0,0,0           	write char
282:  LDC   0,32(0)         	char ' '
283:  OUTC  0,0,0           	write char
284:  LDC   0,112(0)        	char 'p'
285:  OUTC  0,0,0           	write char
286:  LDC   0,97(0)         	char 'a'
287:  OUTC  0,0,0           	write char
288:  LDC   0,103(0)        	char 'g'
289:  OUTC  0,0,0           	write char
290:  LDC   0,97(0)         	char 'a'
291:  OUTC  0,0,0           	write char
292:  LDC   0,114(0)        	char 'r'
293:  OUTC  0,0,0           	write char
294:  LDC   0,58(0)         	char ':'
295:  OUTC  0,0,0           	write char
296:  LDC   0,32(0)         	char ' '
297:  OUTC  0,0,0           	write char
298:  LDC   0,36(0)         	char '$'
299:  OUTC  0,0,0           	write char
300:  LD    0,3(5)          	load id value: pagar
301:  OUT   0,0,0           	write ac
302:  LDC   0,10(0)         	write: salto de línea
303:  OUTC  0,0,0           	write: '\n'
* <- write
* End of execution.
304:  HALT  0,0,0
