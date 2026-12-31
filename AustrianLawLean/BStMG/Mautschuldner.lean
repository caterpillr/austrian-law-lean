import AustrianLawLean.BStMG.Mautprellerei

/-!
# Der Zulassungsbesitzer als Mautschuldner, Haftung für Strafen und Umregistrierung der digitalen Vignette (§§ 3, 4, 11 Abs 5, 14, 20 Abs 5, 23 BStMG 2002)

Fassung: RIS, geltende Fassung am 6. Dezember 2026. BStMG 2002 (Gesetzesnummer 20002090): § 3
(`NOR40033298`), § 4 (`NOR40033299`), § 11 (`NOR40272738`), § 19 (`NOR40272742`), § 14 (`NOR40272741`), § 20 (`NOR40256531`),
§ 23 (`NOR40033318`), § 33 (`NOR40282980`, seit 29. Dezember 2026; Abs 2 unverändert). Die Abfrage mit Datum 1. Juli 2027 liefert für § 4 und § 11 dieselben
Dokumentnummern (keine angekündigte Änderung); seit der Fassung ab 13. Dezember 2025 gilt § 11 in der
heutigen Form (digitale Vignette).

Zitate:
* **§ 3 BStMG:** „Mautgläubiger ist der Bund oder, soweit ihr von diesem das Recht der Fruchtnießung
  eingeräumt wurde, die Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft.“
* **§ 4 BStMG:** „Mautschuldner sind der Kraftfahrzeuglenker und der Zulassungsbesitzer. Mehrere
  Mautschuldner haften zur ungeteilten Hand.“
* **§ 20 Abs 5 BStMG:** „Taten gemäß Abs. 1 bis 3 werden straflos, wenn der Mautschuldner nach Maßgabe
  des § 19 Abs. 2 bis 5 der Aufforderung zur Zahlung der in der Mautordnung festgesetzten Ersatzmaut
  entspricht.“
* **§ 23 Abs 1 und 2 BStMG:** „Zulassungsbesitzer haften für die über die Lenker ihres Fahrzeugs wegen
  Übertretung des § 20 Abs. 2 verhängten Geldstrafen und für die Verfahrenskosten zur ungeteilten
  Hand, wenn sie dem Lenker das Fahrzeug selbst oder über Dritte überlassen haben.“ und „Zulassungsbesitzer
  haben im Strafverfahren gegen den Lenker keine Parteistellung; ein gegen den Lenker ergangener
  Strafbescheid hat für sie keine bindende Wirkung.“
* **§ 19 Abs 4 Satz 1 BStMG:** „Kommt es bei einer Verwaltungsübertretung gemäß § 20 sowie § 32 Abs. 1
  zweiter Satz zu keiner Betretung, so ist die Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft
  befugt, den Zulassungsbesitzer schriftlich zur Zahlung einer Ersatzmaut aufzufordern, sofern der
  Verdacht auf automatischer Überwachung oder dienstlicher Wahrnehmung eines Mautaufsichtsorgans
  beruht.“ (Der Rest und die Zahlungsfrist stehen in `BStMG/Mautprellerei`.)
* **§ 11 Abs 2 Satz 1 BStMG:** „Die zeitabhängige Maut ist vor Benützung von Mautstrecken durch Ankleben
  einer Klebevignette am Fahrzeug oder durch Registrierung des Kennzeichens und des Zulassungsstaates
  eines Fahrzeuges im Mautsystem der Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft zu
  entrichten (digitale Vignette).“
* **§ 11 Abs 5 BStMG:** „Wird eine digitale Jahresvignette infolge Diebstahls des Fahrzeuges, Verlegung
  des dauernden Standorts in den örtlichen Wirkungsbereich einer anderen Behörde, Erlöschens des
  Wunschkennzeichens oder aus vergleichbaren Gründen unbrauchbar, so ist der Zulassungsbesitzer
  berechtigt, die Umregistrierung der digitalen Jahresvignette auf das ihm neu zugewiesene Kennzeichen
  zu beantragen. Von diesen Fällen abgesehen, ist der Zulassungsbesitzer gegen kostendeckenden Ersatz
  des Aufwandes berechtigt, die Umregistrierung der digitalen Jahresvignette auf ein anderes ihm
  zugewiesenes Kennzeichen ein Mal während der Gültigkeitsdauer (Abs. 1 erster Satz) zu beantragen,
  wobei der Betrag von 20 € einschließlich Umsatzsteuer nicht überschritten werden darf. Die
  Umregistrierung muss vor der nächsten Benützung von Mautstrecken erfolgt sein.“
* **§ 14 Abs 1 und 2 Satz 1 BStMG:** „Die Autobahnen- und Schnellstraßen-Finanzierungs-Aktiengesellschaft
  hat Bestimmungen über die Benützung der Mautstrecken festzulegen (Mautordnung).“ und „Die
  Mautordnung bedarf der Genehmigung des Bundesministers für Innovation, Mobilität und Infrastruktur im
  Einvernehmen mit dem Bundesminister für Finanzen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Die Mautordnung

Die Mautordnung wird nach § 14 BStMG von der ASFINAG selbst festgelegt und ministeriell genehmigt; das
Gesetz nennt sie nicht Verordnung des Ministers (§ 33 Abs 2 BStMG, `NOR40282980`, unterscheidet
„Verordnungen auf Grund dieses Bundesgesetzes“ und fügt an: „Gleiches gilt für die Mautordnung.“). Zur Rechtsnatur siehe
`BStMG/Vignette`, Abschnitt `## Spannungen` (VwGH 2022: Durchführungsverordnung nach Art 18 Abs 2 B-VG; VfGH
V 3/2025 und OGH 8 Ob 102/25w von 2025: Rechtsakt des Privatrechts, Allgemeine Geschäftsbedingungen); der übrige Text der Mautordnung wurde hier nicht gelesen. Das Modell nimmt aus ihr nur, was das
Gesetz verweist (Höhe der Ersatzmaut, siehe `BStMG/Mautprellerei`), und nie eine Aussage über das Gesetz.

## Rechtsprechung

Abgefragt: `ris.py judikatur "BStMG 2002 §4" --gericht Vwgh` (0 Treffer), `"BStMG 2002 §23"` (3 Treffer,
alle gelesen), `"BStMG 2002 §20 Abs5"` (15 Treffer) und `"BStMG 2002 §19"` (20 gelesen; sie betreffen
Zustellung und Zahlung), `"BStMG 2002 §19"` beim VfGH (0 Treffer). Eine Websuche nach Entscheidungen zu
Autovermietern als Zulassungsbesitzer fand keine; **keine Rechtsprechung** zur Frage, ob der Autovermieter
als Zulassungsbesitzer Mautschuldner ist oder ob seine Zahlung der Ersatzmaut den Mieter straflos
macht (Issue #102, teilweise: nur Materialien, siehe unten; Volltextsuche am 9. Dezember 2026 in Vwgh und Lvwg mit
„Mietfahrzeug Ersatzmaut“, „Vermieter BStMG Zulassungsbesitzer“, „BStMG überlassen Miete“, „BStMG Mietwagen“,
„BStMG Leasing Zulassungsbesitzer“: kein einschlägiger Treffer; der einzige Lvwg-Treffer, LVwG-1-123/R15-2015,
13. August 2015, erwähnt den Vermieter nur als Auskunftsquelle des Lenkers). VwGH 2005/06/0371, 26. Jänner 2006
(`ECLI:AT:VWGH:2006:2005060371.X01`, `JWR_2005060371_20060126X01`) bestätigt nur den Wortlaut von § 19 Abs 4: Dass
nur der Zulassungsbesitzer schriftlich zur Zahlung aufgefordert wurde, „entspricht dem § 19 BStMG (insbesondere dem
Abs. 4 dieses Paragraphen)“; zur Vermietung sagt er nichts. VwGH 2005/06/0387 betrifft eine GmbH als Zulassungsbesitzerin
eines Lkw, die Entscheidung nennt keine Vermietung (Volltext `JWT_2005060387_20061128X00` gelesen).
Wortlaut zu § 23 (VwGH 2005/06/0387, 28. November 2006):
* `ECLI:AT:VWGH:2006:2005060387.X04`: »Nach dem letzten Halbsatz des § 23 Abs. 2 BStMG 2002 besteht
  keine Bindung (im Sinne einer Vorfrage gemäß § 38 AVG) an das gegen einen Lenker ergangene
  (rechtskräftige) Straferkenntnis, vielmehr ist gegen den Zulassungsbesitzer ein neuerliches
  Verwaltungsverfahren nach den Vorschriften des BStMG 2002 durchzuführen. In diesem Verfahren wird mit
  Bescheid über die Haftung des Zulassungsbesitzers abgesprochen. Der Zulassungsbesitzer kann alles
  vorbringen, was der Inanspruchnahme seiner Haftung dem Grunde oder der (vollen) Höhe nach
  entgegensteht.« Das konkretisiert den Wortlaut („keine bindende Wirkung“) (`haftung`).
* `.X06`: Der VwGH „hegt, ebenso wie der VfGH im in der vorliegenden Beschwerdesache ergangenen
  Ablehnungsbeschluss vom 29. November 2005, B 814/05, keine Bedenken gegen die Verfassungsmäßigkeit des
  § 23 Abs. 2 BStMG 2002“.

## Materialien (nicht bindend; Issue #102, teilweise)

Erläuterungen zur Regierungsvorlage 1139 der Beilagen XXI. GP (BStMG 2002), gelesen auf parlament.gv.at
(`https://www.parlament.gv.at/dokument/XXI/I/1139/fnameorig_000495.html`). Sie entscheiden die Frage nicht, ob die
gewerbliche Vermietung ein „Überlassen“ ist; eine Vermietung nennen sie nicht ausdrücklich.
* Zu § 23: „In materieller Hinsicht setzt die Haftung voraus, dass der Zulassungsbesitzer das Fahrzeug dem Lenker
  direkt oder indirekt überlassen hat. Dieses Kriterium soll ausschließen, dass der Zulassungsbesitzer auch in
  Fällen haftet, in denen er – wie beispielsweise bei Diebstahl oder unbefugter Inbetriebnahme des Fahrzeuges – mit
  der Mautprellerei nichts zu tun hat.“ Der Gesetzgeber begründet die Haftung damit, dass der Zulassungsbesitzer
  „aus dem Delikt regelmäßig den wirtschaftlichen Vorteil zieht“, und es sei ihm zumutbar, „sich beim Lenker zu
  regressieren“; es könne „neben eigenem Verschulden auch andere zureichende Gründe geben, Personen für das Verhalten
  Dritter einstehen zu lassen“. Das Überlassen ist damit die gewollte Weitergabe, nicht der
  Diebstahl (**Lesart aus Materialien**; die Vermietung als Überlassen bleibt Anwendung). Das Kriterium betrifft die Haftung für Geldstrafen und
  Verfahrenskosten; für die Mautschuld selbst heißt es in den Erläuterungen: „In solchen Fällen hält es der Entwurf
  zwar für gerechtfertigt, dem Zulassungsbesitzer eine Haftung für die Mautschuld selbst aufzuerlegen; eine Haftung
  für Geldstrafen und für die Kosten des Strafverfahrens ginge hingegen zu weit.“ Ob der Zulassungsbesitzer ohne
  Überlassen für die Mautschuld haftet, ist hier nicht modelliert (Issue-Kandidat).
* Zu § 20: „Im Unterschied zur Haftung für die Mautschuld betrifft die Strafdrohung nur den Lenker.“ Zu § 19:
  Die Aufforderung ergehe schriftlich an den Zulassungsbesitzer, weil „in dieser Konstellation allerdings der Lenker
  unbekannt ist“; die „fristgerechte Begleichung“ der Ersatzmaut mache „die Tat straflos“. Dass die Zahlung des
  Zulassungsbesitzers die Tat des unbekannten Lenkers straflos macht, ist damit der Zweck der Regelung (stützt
  `ersatzmaut_zahler`); den Fall des Vermieters, der den Mieter kennt, behandeln die Materialien nicht.

## Befunde

* **Lenker und Zulassungsbesitzer schulden die Maut gemeinsam (`gesamtschuld`, `zahlung_senkt`):** Jeder
  der beiden Mautschuldner haftet für die ganze Maut; zahlt einer, sinkt die Schuld des anderen im selben
  Maß. Wer zahlt, ist gleichgültig (`zahler_gleichgueltig`). Wer weder Lenker noch Zulassungsbesitzer ist
  (Beifahrer, Vermieter, der nicht Zulassungsbesitzer ist), ist nach § 4 nicht Mautschuldner
  (`mautschuldner`).
* **Die Ersatzmaut des Zulassungsbesitzers wirkt auch für den Lenker (`ersatzmaut_zahler`):** § 20 Abs 5
  macht die Tat straflos, wenn „der Mautschuldner“ der Aufforderung entspricht, nicht „der Lenker“. Zahlt
  der Zulassungsbesitzer (etwa der Autovermieter) die Ersatzmaut nach § 19 Abs 4 rechtzeitig, ist die Tat
  des Lenkers straflos; ein Dritter, der kein Mautschuldner ist, bewirkt das im Modell nicht (**Anwendung
  des Wortlauts, keine Rechtsprechung**).
* **Die Strafe des Lenkers trifft den Zulassungsbesitzer nur bei fahrleistungsabhängiger Maut und
  Überlassung (`haftung_nur_abs2_bei_miete`):** Wer ohne Lenker vermietet (Lkw über 3,5 Tonnen), haftet als
  Zulassungsbesitzer für die Geldstrafe und die Kosten des Mieters (§ 23 Abs 1; **Anwendung:** die
  Vermietung ist ein „Überlassen“), nicht aber für die Strafe wegen fehlender Vignette (§ 20 Abs 1), wohl
  aber, als Mautschuldner nach § 4, für die Maut selbst. Die Haftung wird durch Bescheid in einem
  eigenen Verfahren festgestellt; der Strafbescheid gegen den Lenker bindet nicht (`haftung`).
* **Umregistrierung der digitalen Jahresvignette (`umregistrierung_beispiele`):** Erlischt das
  Wunschkennzeichen, darf der Zulassungsbesitzer die Umregistrierung auf das neue Kennzeichen beantragen
  (das Gesetz nennt dafür kein Entgelt); sonst nur einmal während der Gültigkeit gegen kostendeckenden
  Ersatz bis höchstens 20 Euro, beim zweiten Mal gar nicht. Der Betrag liegt nie über 20 Euro
  (`umregistrierung_hoechstens_20`).

**Annahmen:** (1) Beträge in Cent. (2) ‚Berechtigt ohne gesetzliches Entgelt‘ heißt nur, dass das Gesetz
keines nennt; ob die Mautordnung eines vorsieht, ist nicht geprüft. (3) Ob eine Person Lenker oder
Zulassungsbesitzer ist, bestimmt der Aufrufer (ein Mieter, der selbst fährt, ist Lenker). (4) Die
Zahlung der Ersatzmaut durch den Zulassungsbesitzer wird wie die des Lenkers behandelt; die Zahlung
muss in der Frist und richtig erfolgen (`BStMG/Mautprellerei.beurteilung`).

## Nicht modelliert

* Die Einhebung der Maut selbst, die Verjährung der Mautschuld, die zivilrechtlichen Ansprüche der
  Mautgläubigerin und des Autovermieters gegen den Mieter (Rückgriff), das Verfahren zur Feststellung der
  Haftung im Einzelnen, Mautbefreiungen und die Mautordnung (siehe oben).
* Unterschiede der Umregistrierung bei der Klebevignette (§ 11 Abs 4), Umregistrierungen bei
  Zehntages- und Zweimonatsvignetten, bedingte Umregistrierungen (§ 11 Abs 6 Satz 2).
* Die Strafzumessung und das Verfahren gegen den Lenker (siehe `BStMG/Mautprellerei`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 3, 4, 11, 14, 19, 20, 23, 33 BStMG | `gesamtschuld`, `zahler_gleichgueltig`, `ersatzmaut_zahler`, `haftung_nur_abs2_bei_miete`, `umregistrierung_hoechstens_20`

namespace AustrianLawLean.BStMG.Mautschuldner

open AustrianLawLean.AVG.Fristen AustrianLawLean.BStMG.Mautprellerei

/-! ## Wer Mautschuldner ist (§ 4) -/

/-- Die Beteiligten an einer Fahrt auf der Mautstrecke. -/
inductive Beteiligter where
  /-- Der Kraftfahrzeuglenker (auch der Mieter, der selbst fährt). -/
  | lenker
  /-- Der Zulassungsbesitzer (auch der Autovermieter). -/
  | zulassungsbesitzer
  /-- Wer weder Lenker noch Zulassungsbesitzer ist. -/
  | dritter
  deriving DecidableEq, Repr

/-- § 4 Satz 1 BStMG: Mautschuldner sind der Kraftfahrzeuglenker und der Zulassungsbesitzer. -/
def mautschuldner : Beteiligter → Bool
  | .lenker => true
  | .zulassungsbesitzer => true
  | .dritter => false

/-- Die zwei Mautschuldner, die etwas bezahlen können. -/
inductive Schuldner where
  | lenker
  | zulassungsbesitzer
  deriving DecidableEq, Repr

/-- § 4 Satz 2 BStMG: Offene Maut in Cent nach den Zahlungen der Mautschuldner (ungeteilte Hand: Jede
    Zahlung mindert die Schuld für alle, nie unter null). -/
def offen (maut : Nat) (zahlungen : List (Schuldner × Nat)) : Nat :=
  maut - (zahlungen.map Prod.snd).sum

/-- Befund: Die Zahlung des einen mindert, was der andere noch schuldet. -/
theorem zahlung_senkt (maut x : Nat) (s : Schuldner) (zs : List (Schuldner × Nat)) :
    offen maut ((s, x) :: zs) = offen (maut - x) zs := by
  simp only [offen, List.map_cons, List.sum_cons]
  omega

/-- Befund: Zahlt einer der beiden die ganze Maut, ist nichts mehr offen; es ist gleichgültig, wer. -/
theorem gesamtschuld (maut : Nat) :
    offen maut [(.lenker, maut)] = 0 ∧ offen maut [(.zulassungsbesitzer, maut)] = 0 := by
  simp [offen]

/-- Befund: Wer von beiden zahlt, ändert nichts an der offenen Maut. -/
theorem zahler_gleichgueltig (maut x : Nat) :
    offen maut [(.lenker, x)] = offen maut [(.zulassungsbesitzer, x)] := rfl

/-- Befund: Zahlungen von je der Hälfte tilgen die Maut (Beispiel mit 7,30 Euro Maut: 3,65 Euro jeder). -/
example : offen 730 [(.lenker, 365), (.zulassungsbesitzer, 365)] = 0 ∧
    offen 730 [(.lenker, 365)] = 365 ∧ offen 730 [(.lenker, 800)] = 0 := by
  decide

/-- Beispiele: alle Ausgänge von `mautschuldner`. -/
example : mautschuldner .lenker = true ∧ mautschuldner .zulassungsbesitzer = true ∧
    mautschuldner .dritter = false := by
  decide

/-! ## Die Ersatzmaut des Zulassungsbesitzers (§ 19 Abs 4, § 20 Abs 5) -/

/-- § 20 Abs 5 BStMG: Straflos wird die Tat nur, wenn der **Mautschuldner** der Aufforderung entspricht.
    Hier: Ein Beteiligter zahlt; das Ergebnis nach `BStMG/Mautprellerei.beurteilung` lautet
    „straflos durch Ersatzmaut“ und der Zahler ist Mautschuldner (Lenker oder Zulassungsbesitzer). -/
def straflosDurchZahlung (zahler : Beteiligter) (s : Sachverhalt) (heute : Tag) : Bool :=
  mautschuldner zahler && decide (beurteilung s heute = .straflosDurchErsatzmaut)

/-- Befund: Ein Dritter macht die Tat nie straflos; der Zulassungsbesitzer genauso wie der Lenker. -/
theorem ersatzmaut_zahler (s : Sachverhalt) (heute : Tag) :
    straflosDurchZahlung .dritter s heute = false ∧
    straflosDurchZahlung .zulassungsbesitzer s heute = straflosDurchZahlung .lenker s heute := by
  simp [straflosDurchZahlung, mautschuldner]

/-- Beispiele: Aufforderung an den Zulassungsbesitzer nach Abs 4 am Tag 100, Zahlung am Tag 120, richtig
    (innerhalb von 28 Tagen): straflos, wenn der Zulassungsbesitzer zahlt; nicht, wenn ein Dritter zahlt;
    nicht bei Zahlung nach der Frist. -/
theorem ersatzmaut_beispiele :
    straflosDurchZahlung .zulassungsbesitzer
      { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
        zahlung := some 120 } 130 = true ∧
    straflosDurchZahlung .dritter
      { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
        zahlung := some 120 } 130 = false ∧
    straflosDurchZahlung .zulassungsbesitzer
      { entrichtet := false, aufforderung := some (.schriftlichAnZulassungsbesitzer, 100),
        zahlung := some 129 } 130 = false := by
  decide

/-! ## Haftung des Zulassungsbesitzers für die Strafe (§ 23) -/

/-- Wie weit der Zulassungsbesitzer für die Strafe des Lenkers haftet. -/
inductive Haftung where
  /-- Keine Haftung nach § 23 Abs 1 (andere Übertretung als § 20 Abs 2, oder nicht überlassen). -/
  | keine
  /-- Haftung dem Grunde nach (§ 23 Abs 1); sie wird erst mit Bescheid im eigenen Verfahren
      festgestellt (VwGH 2005/06/0387). -/
  | demGrundeNach
  /-- Die Haftung ist durch Bescheid festgestellt. -/
  | festgestellt
  deriving DecidableEq, Repr

/-- § 23 Abs 1 und 2 BStMG, VwGH 2005/06/0387: Haftung des Zulassungsbesitzers. -/
def haftung (u : Uebertretung) (ueberlassen bescheidErgangen : Bool) : Haftung :=
  if zulassungsbesitzerHaftet u ueberlassen then
    if bescheidErgangen then .festgestellt else .demGrundeNach
  else .keine

/-- Befund: Wer ohne Lenker vermietet (ein Überlassen), haftet für die Strafe nach § 20 Abs 2
    (fahrleistungsabhängige Maut), nicht für die nach § 20 Abs 1 (Vignette); auf einen Strafbescheid
    gegen den Lenker kommt es dabei nicht an. -/
theorem haftung_nur_abs2_bei_miete :
    haftung .abs2 true false = .demGrundeNach ∧ haftung .abs2 true true = .festgestellt ∧
    haftung .abs1 true true = .keine ∧ haftung .abs2 false true = .keine ∧
    haftung .abs3 true false = .keine := by
  decide

/-- Befund: Haftung gibt es nur bei Überlassung und nur bei fahrleistungsabhängiger Maut (§ 20 Abs 2). -/
theorem haftung_braucht_abs2_und_ueberlassung (u : Uebertretung) (ue b : Bool)
    (h : haftung u ue b ≠ .keine) : u = .abs2 ∧ ue = true := by
  unfold haftung at h
  split at h
  · rename_i hh
    exact haftung_nur_abs2 u ue hh
  · exact absurd rfl h

/-! ## Umregistrierung der digitalen Jahresvignette (§ 11 Abs 5) -/

/-- Anlass der Umregistrierung. -/
inductive Anlass where
  /-- Diebstahl des Fahrzeuges. -/
  | diebstahl
  /-- Verlegung des dauernden Standorts in den Bereich einer anderen Behörde. -/
  | standortverlegung
  /-- Erlöschen des Wunschkennzeichens (siehe `KFG/Kennzeichen`). -/
  | wunschkennzeichenErloschen
  /-- Vergleichbarer Grund (die Vignette wurde unbrauchbar). -/
  | vergleichbar
  /-- Kein solcher Grund: freiwilliger Wechsel auf ein anderes zugewiesenes Kennzeichen. -/
  | freiwillig
  deriving DecidableEq, Repr

/-- Ob und wie umregistriert werden kann. -/
inductive Umregistrierung where
  /-- Der Zulassungsbesitzer ist berechtigt; ein Entgelt nennt das Gesetz nicht. -/
  | berechtigtOhneGesetzlichesEntgelt
  /-- Berechtigt gegen kostendeckenden Ersatz, höchstens so viel Cent. -/
  | gegenKostenersatzHoechstens (cent : Nat)
  /-- Nicht berechtigt (schon einmal freiwillig umregistriert). -/
  | nichtBerechtigt
  deriving DecidableEq, Repr

/-- § 11 Abs 5 BStMG: Umregistrierung der digitalen Jahresvignette. -/
def umregistrierung (a : Anlass) (schonEinmalFreiwillig : Bool) : Umregistrierung :=
  match a with
  | .freiwillig =>
    if schonEinmalFreiwillig then .nichtBerechtigt else .gegenKostenersatzHoechstens 2000
  | _ => .berechtigtOhneGesetzlichesEntgelt

/-- Beispiele: alle Ausgänge. -/
theorem umregistrierung_beispiele :
    umregistrierung .wunschkennzeichenErloschen false = .berechtigtOhneGesetzlichesEntgelt ∧
    umregistrierung .diebstahl true = .berechtigtOhneGesetzlichesEntgelt ∧
    umregistrierung .freiwillig false = .gegenKostenersatzHoechstens 2000 ∧
    umregistrierung .freiwillig true = .nichtBerechtigt := by
  decide

/-- Befund: Der Kostenersatz beträgt nie mehr als 20 Euro. -/
theorem umregistrierung_hoechstens_20 (a : Anlass) (b : Bool) (c : Nat)
    (h : umregistrierung a b = .gegenKostenersatzHoechstens c) : c ≤ 2000 := by
  cases a <;> cases b <;> simp_all [umregistrierung]

end AustrianLawLean.BStMG.Mautschuldner
