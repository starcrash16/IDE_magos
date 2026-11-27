* Compilación a código TM
* Archivo: ej1_expresion_ab.tm
* Variables (st_lookup): a->0(gp), b->1(gp), r->2(gp)
* Standard prelude:
  0:  LD    6,0(0)          	load maxaddress from location 0
  1:  ST    0,0(0)          	clear location 0
* End of standard prelude.
  2:  LDC   0,0.0(0)        	float r = 0.0
  3:  ST    0,2(5)          	inicializar: r
* -> write: cout
* write string "Ingrese el valor de A:"
  4:  LDC   0,73(0)         	char 'I'
  5:  OUTC  0,0,0           	write char
  6:  LDC   0,110(0)        	char 'n'
  7:  OUTC  0,0,0           	write char
  8:  LDC   0,103(0)        	char 'g'
  9:  OUTC  0,0,0           	write char
 10:  LDC   0,114(0)        	char 'r'
 11:  OUTC  0,0,0           	write char
 12:  LDC   0,101(0)        	char 'e'
 13:  OUTC  0,0,0           	write char
 14:  LDC   0,115(0)        	char 's'
 15:  OUTC  0,0,0           	write char
 16:  LDC   0,101(0)        	char 'e'
 17:  OUTC  0,0,0           	write char
 18:  LDC   0,32(0)         	char ' '
 19:  OUTC  0,0,0           	write char
 20:  LDC   0,101(0)        	char 'e'
 21:  OUTC  0,0,0           	write char
 22:  LDC   0,108(0)        	char 'l'
 23:  OUTC  0,0,0           	write char
 24:  LDC   0,32(0)         	char ' '
 25:  OUTC  0,0,0           	write char
 26:  LDC   0,118(0)        	char 'v'
 27:  OUTC  0,0,0           	write char
 28:  LDC   0,97(0)         	char 'a'
 29:  OUTC  0,0,0           	write char
 30:  LDC   0,108(0)        	char 'l'
 31:  OUTC  0,0,0           	write char
 32:  LDC   0,111(0)        	char 'o'
 33:  OUTC  0,0,0           	write char
 34:  LDC   0,114(0)        	char 'r'
 35:  OUTC  0,0,0           	write char
 36:  LDC   0,32(0)         	char ' '
 37:  OUTC  0,0,0           	write char
 38:  LDC   0,100(0)        	char 'd'
 39:  OUTC  0,0,0           	write char
 40:  LDC   0,101(0)        	char 'e'
 41:  OUTC  0,0,0           	write char
 42:  LDC   0,32(0)         	char ' '
 43:  OUTC  0,0,0           	write char
 44:  LDC   0,65(0)         	char 'A'
 45:  OUTC  0,0,0           	write char
 46:  LDC   0,58(0)         	char ':'
 47:  OUTC  0,0,0           	write char
 48:  LDC   0,10(0)         	write: salto de línea
 49:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> a
 50:  IN    0,0,0           	read int value
 51:  ST    0,0(5)          	read: store value in a
* <- read
* -> write: cout
* write string "Ingrese el valor de B:"
 52:  LDC   0,73(0)         	char 'I'
 53:  OUTC  0,0,0           	write char
 54:  LDC   0,110(0)        	char 'n'
 55:  OUTC  0,0,0           	write char
 56:  LDC   0,103(0)        	char 'g'
 57:  OUTC  0,0,0           	write char
 58:  LDC   0,114(0)        	char 'r'
 59:  OUTC  0,0,0           	write char
 60:  LDC   0,101(0)        	char 'e'
 61:  OUTC  0,0,0           	write char
 62:  LDC   0,115(0)        	char 's'
 63:  OUTC  0,0,0           	write char
 64:  LDC   0,101(0)        	char 'e'
 65:  OUTC  0,0,0           	write char
 66:  LDC   0,32(0)         	char ' '
 67:  OUTC  0,0,0           	write char
 68:  LDC   0,101(0)        	char 'e'
 69:  OUTC  0,0,0           	write char
 70:  LDC   0,108(0)        	char 'l'
 71:  OUTC  0,0,0           	write char
 72:  LDC   0,32(0)         	char ' '
 73:  OUTC  0,0,0           	write char
 74:  LDC   0,118(0)        	char 'v'
 75:  OUTC  0,0,0           	write char
 76:  LDC   0,97(0)         	char 'a'
 77:  OUTC  0,0,0           	write char
 78:  LDC   0,108(0)        	char 'l'
 79:  OUTC  0,0,0           	write char
 80:  LDC   0,111(0)        	char 'o'
 81:  OUTC  0,0,0           	write char
 82:  LDC   0,114(0)        	char 'r'
 83:  OUTC  0,0,0           	write char
 84:  LDC   0,32(0)         	char ' '
 85:  OUTC  0,0,0           	write char
 86:  LDC   0,100(0)        	char 'd'
 87:  OUTC  0,0,0           	write char
 88:  LDC   0,101(0)        	char 'e'
 89:  OUTC  0,0,0           	write char
 90:  LDC   0,32(0)         	char ' '
 91:  OUTC  0,0,0           	write char
 92:  LDC   0,66(0)         	char 'B'
 93:  OUTC  0,0,0           	write char
 94:  LDC   0,58(0)         	char ':'
 95:  OUTC  0,0,0           	write char
 96:  LDC   0,10(0)         	write: salto de línea
 97:  OUTC  0,0,0           	write: '\n'
* <- write
* -> read: cin >> b
 98:  IN    0,0,0           	read int value
 99:  ST    0,1(5)          	read: store value in b
* <- read
* -> assign: r
* -> Op /
* -> Op ^
* -> Op +
100:  LD    0,0(5)          	load id value: a
101:  ST    0,0(6)          	op: push left
102:  LD    0,1(5)          	load id value: b
103:  LD    1,0(6)          	op: load left
104:  ADD   0,1,0           	op +
* <- Op +
105:  ST    0,0(6)          	op: push left
106:  LDC   0,2(0)          	load const 2
107:  LD    1,0(6)          	op: load left
108:  ST    0,-1(6)         	op ^: contador = exponente
109:  LDC   0,1(0)          	op ^: resultado = 1
110:  ST    0,-2(6)         	op ^: guardar resultado
111:  LD    0,-1(6)         	op ^: cargar contador
112:  JLE   0,8(7)          	op ^: contador <= 0 -> fin
113:  LD    0,-2(6)         	op ^: cargar resultado
114:  LD    1,0(6)          	op ^: cargar base
115:  MUL   0,0,1           	op ^: resultado * base
116:  ST    0,-2(6)         	op ^: guardar resultado
117:  LD    0,-1(6)         	op ^: cargar contador
118:  LDA   0,-1(0)         	op ^: contador - 1
119:  ST    0,-1(6)         	op ^: guardar contador
120:  LDA   7,-10(7)        	op ^: repetir
121:  LD    0,-2(6)         	op ^: ac = resultado
* <- Op ^
122:  LDC   1,1.0(0)        	conversión implícita int→float
123:  MUL   0,0,1           	ac = ac * 1.0
124:  ST    0,0(6)          	op: push left
125:  LDC   0,3.0(0)        	load const 3.0
126:  LD    1,0(6)          	op: load left
127:  DIV   0,1,0           	op /
* <- Op /
128:  ST    0,2(5)          	assign: store value in r
* <- assign
* -> write: cout
* write string "Valores ingresados -> A = "
129:  LDC   0,86(0)         	char 'V'
130:  OUTC  0,0,0           	write char
131:  LDC   0,97(0)         	char 'a'
132:  OUTC  0,0,0           	write char
133:  LDC   0,108(0)        	char 'l'
134:  OUTC  0,0,0           	write char
135:  LDC   0,111(0)        	char 'o'
136:  OUTC  0,0,0           	write char
137:  LDC   0,114(0)        	char 'r'
138:  OUTC  0,0,0           	write char
139:  LDC   0,101(0)        	char 'e'
140:  OUTC  0,0,0           	write char
141:  LDC   0,115(0)        	char 's'
142:  OUTC  0,0,0           	write char
143:  LDC   0,32(0)         	char ' '
144:  OUTC  0,0,0           	write char
145:  LDC   0,105(0)        	char 'i'
146:  OUTC  0,0,0           	write char
147:  LDC   0,110(0)        	char 'n'
148:  OUTC  0,0,0           	write char
149:  LDC   0,103(0)        	char 'g'
150:  OUTC  0,0,0           	write char
151:  LDC   0,114(0)        	char 'r'
152:  OUTC  0,0,0           	write char
153:  LDC   0,101(0)        	char 'e'
154:  OUTC  0,0,0           	write char
155:  LDC   0,115(0)        	char 's'
156:  OUTC  0,0,0           	write char
157:  LDC   0,97(0)         	char 'a'
158:  OUTC  0,0,0           	write char
159:  LDC   0,100(0)        	char 'd'
160:  OUTC  0,0,0           	write char
161:  LDC   0,111(0)        	char 'o'
162:  OUTC  0,0,0           	write char
163:  LDC   0,115(0)        	char 's'
164:  OUTC  0,0,0           	write char
165:  LDC   0,32(0)         	char ' '
166:  OUTC  0,0,0           	write char
167:  LDC   0,45(0)         	char '-'
168:  OUTC  0,0,0           	write char
169:  LDC   0,62(0)         	char '>'
170:  OUTC  0,0,0           	write char
171:  LDC   0,32(0)         	char ' '
172:  OUTC  0,0,0           	write char
173:  LDC   0,65(0)         	char 'A'
174:  OUTC  0,0,0           	write char
175:  LDC   0,32(0)         	char ' '
176:  OUTC  0,0,0           	write char
177:  LDC   0,61(0)         	char '='
178:  OUTC  0,0,0           	write char
179:  LDC   0,32(0)         	char ' '
180:  OUTC  0,0,0           	write char
181:  LD    0,0(5)          	load id value: a
182:  OUT   0,0,0           	write ac
* write string ", B = "
183:  LDC   0,44(0)         	char ','
184:  OUTC  0,0,0           	write char
185:  LDC   0,32(0)         	char ' '
186:  OUTC  0,0,0           	write char
187:  LDC   0,66(0)         	char 'B'
188:  OUTC  0,0,0           	write char
189:  LDC   0,32(0)         	char ' '
190:  OUTC  0,0,0           	write char
191:  LDC   0,61(0)         	char '='
192:  OUTC  0,0,0           	write char
193:  LDC   0,32(0)         	char ' '
194:  OUTC  0,0,0           	write char
195:  LD    0,1(5)          	load id value: b
196:  OUT   0,0,0           	write ac
197:  LDC   0,10(0)         	write: salto de línea
198:  OUTC  0,0,0           	write: '\n'
* <- write
* -> write: cout
* write string "Resultado: (A + B)^2 / 3 = "
199:  LDC   0,82(0)         	char 'R'
200:  OUTC  0,0,0           	write char
201:  LDC   0,101(0)        	char 'e'
202:  OUTC  0,0,0           	write char
203:  LDC   0,115(0)        	char 's'
204:  OUTC  0,0,0           	write char
205:  LDC   0,117(0)        	char 'u'
206:  OUTC  0,0,0           	write char
207:  LDC   0,108(0)        	char 'l'
208:  OUTC  0,0,0           	write char
209:  LDC   0,116(0)        	char 't'
210:  OUTC  0,0,0           	write char
211:  LDC   0,97(0)         	char 'a'
212:  OUTC  0,0,0           	write char
213:  LDC   0,100(0)        	char 'd'
214:  OUTC  0,0,0           	write char
215:  LDC   0,111(0)        	char 'o'
216:  OUTC  0,0,0           	write char
217:  LDC   0,58(0)         	char ':'
218:  OUTC  0,0,0           	write char
219:  LDC   0,32(0)         	char ' '
220:  OUTC  0,0,0           	write char
221:  LDC   0,40(0)         	char '('
222:  OUTC  0,0,0           	write char
223:  LDC   0,65(0)         	char 'A'
224:  OUTC  0,0,0           	write char
225:  LDC   0,32(0)         	char ' '
226:  OUTC  0,0,0           	write char
227:  LDC   0,43(0)         	char '+'
228:  OUTC  0,0,0           	write char
229:  LDC   0,32(0)         	char ' '
230:  OUTC  0,0,0           	write char
231:  LDC   0,66(0)         	char 'B'
232:  OUTC  0,0,0           	write char
233:  LDC   0,41(0)         	char ')'
234:  OUTC  0,0,0           	write char
235:  LDC   0,94(0)         	char '^'
236:  OUTC  0,0,0           	write char
237:  LDC   0,50(0)         	char '2'
238:  OUTC  0,0,0           	write char
239:  LDC   0,32(0)         	char ' '
240:  OUTC  0,0,0           	write char
241:  LDC   0,47(0)         	char '/'
242:  OUTC  0,0,0           	write char
243:  LDC   0,32(0)         	char ' '
244:  OUTC  0,0,0           	write char
245:  LDC   0,51(0)         	char '3'
246:  OUTC  0,0,0           	write char
247:  LDC   0,32(0)         	char ' '
248:  OUTC  0,0,0           	write char
249:  LDC   0,61(0)         	char '='
250:  OUTC  0,0,0           	write char
251:  LDC   0,32(0)         	char ' '
252:  OUTC  0,0,0           	write char
253:  LD    0,2(5)          	load id value: r
254:  OUT   0,0,0           	write ac
255:  LDC   0,10(0)         	write: salto de línea
256:  OUTC  0,0,0           	write: '\n'
* <- write
* End of execution.
257:  HALT  0,0,0
