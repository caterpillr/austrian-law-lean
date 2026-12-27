import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.FSG.Stichtag
import AustrianLawLean.StVO.Alkohol

/-!
# Vorläufige Abnahme des Führerscheins und Zwangsmaßnahmen (§§ 38, 39 FSG)

Wann nimmt die Polizei den Führerschein ab, wann gibt es ihn zurück, und darf man bis dahin fahren? Wann dürfen die Organe jemanden am Fahren hindern?

Fassung: RIS, geltende Fassung am 27. Dezember 2026, CC BY 4.0. § 38 (`NOR40216169`), § 39 (`NOR40277418`) FSG, Gesetzesnummer `10012723`. Die Sätze über Zustand, Alkohol und entzogene Berechtigung und die Abs 2 bis 5 gelten so seit 19. Jänner 2013
(ältester gelesener Stand vom 19. Jänner 2013); die Pflicht zur Abnahme wegen Geschwindigkeit seit 1. September 2023 (vorher ‚können‘, § 43 Abs 34), das Zweitdokument und der Wegfall der Ablieferungsklausel im dritten Satz seit 1. September 2026 (§ 43 Abs 36),
Abs 1a erst seit den Voraussetzungen für den Echtbetrieb am 18. Oktober 2022 (§ 43 Abs 29), die Auflagen-Ziffer des § 38 seit 1. September 2019 (§ 43 Abs 27). Vor den Stichtagen antwortet das Modell `offen`.

§ 39 Abs 1 FSG (Auszug): „Die Organe des öffentlichen Sicherheitsdienstes und der Straßenaufsicht haben einem Kraftfahrzeuglenker, aus dessen Verhalten deutlich zu erkennen ist, dass er insbesondere infolge Alkohol- oder Suchtmittelgenusses, Einnahme von
Medikamenten oder eines außergewöhnlichen Erregungs- oder Ermüdungszustandes nicht mehr die volle Herrschaft über seinen Geist und seinen Körper besitzt, den Führerschein, den Mopedausweis oder gegebenenfalls beide Dokumente vorläufig abzunehmen, wenn er ein
Kraftfahrzeug lenkt, in Betrieb nimmt oder versucht, es in Betrieb zu nehmen. Weiters haben die Organe die genannten Dokumente vorläufig abzunehmen, wenn ein Alkoholgehalt des Blutes von 0,8 g/l (0,8 Promille) oder mehr oder ein Alkoholgehalt der Atemluft
von 0,4 mg/l oder mehr festgestellt wurde oder der Lenker eine Übertretung gemäß § 99 Abs. 1 lit. b oder c StVO 1960 begangen hat […] Außerdem haben diese Organe Personen, denen die Lenkberechtigung mit Bescheid vollstreckbar entzogen wurde oder über die
ein mit Bescheid vollstreckbares Lenkverbot verhängt wurde, den Führerschein, den Mopedausweis oder gegebenenfalls beide Dokumente abzunehmen. Ist eine Person im Besitz eines Führerscheines oder Mopedausweises, obwohl dieser Person ein Führerschein oder
Mopedausweis bereits vorläufig abgenommen und nicht wieder ausgefolgt wurde, so ist dieser Führerschein oder Mopedausweis von den genannten Organen ebenfalls abzunehmen. Ebenso haben diese Organe bei mit technischen Hilfsmitteln festgestellten
Geschwindigkeitsübertretungen, die mit einer Entziehung geahndet werden, den Führerschein vorläufig abzunehmen. Bei der vorläufigen Abnahme ist eine Bescheinigung auszustellen, in der die Gründe für die Abnahme und eine Belehrung über die zur Wiedererlangung
des Führerscheines oder Mopedausweises erforderlichen Schritte enthalten sind.“

§ 39 Abs 2 FSG: „Der vorläufig abgenommene Führerschein oder Mopedausweis ist unverzüglich der Behörde vorzulegen, in deren örtlichem Wirkungsbereich er abgenommen wurde; wurde der Führerschein oder Mopedausweis jedoch wegen eines außergewöhnlichen
Erregungs- oder Ermüdungszustandes vorläufig abgenommen, so ist er dem Besitzer wieder auszufolgen, wenn dieser die volle Herrschaft über seinen Geist und seinen Körper vor Ablauf von zwei Tagen, gerechnet vom Tage der vorläufigen Abnahme, wiedererlangt hat.“

§ 39 Abs 3 FSG: „Die im Abs. 2 angeführte Behörde hat den vorläufig abgenommenen Führerschein dem Besitzer auf Antrag binnen drei Tagen, gerechnet vom Tage der vorläufigen Abnahme, auszufolgen, sofern nicht ein Entziehungsverfahren eingeleitet wird.“

§ 39 Abs 4 FSG: „Wird kein Entziehungsverfahren eingeleitet oder der vorläufig abgenommene Führerschein nach Ablauf der dreitägigen Frist nicht ausgefolgt, ist er unverzüglich der Behörde zu übermitteln, in deren örtlichem Wirkungsbereich der
Führerscheinbesitzer seinen Wohnsitz hat.“

§ 39 Abs 5 FSG: „Das Lenken von Kraftfahrzeugen, für die der Besitz einer Lenkberechtigung vorgeschrieben ist, vor der Wiederausfolgung des vorläufig abgenommenen Führerscheines oder das Lenken von Motorfahrrädern, Invalidenkraftfahrzeugen oder vierrädrigen
Leichtkraftfahrzeugen vor der Wiederausfolgung des vorläufig abgenommenen Mopedausweises ist unzulässig.“

§ 38 Abs 1 FSG: „Die Organe des öffentlichen Sicherheitsdienstes und der Straßenaufsicht sind berechtigt, Personen am Lenken oder an der Inbetriebnahme eines Fahrzeuges zu hindern, wenn diese hiedurch eine Übertretung begehen oder begehen würden: 1. des § 1
Abs. 3 (Lenken ohne gültige Lenkberechtigung für die betreffende Klasse), 2. des § 23 Abs. 5 letzter Satz […], 3. des § 1 Abs. 5 […], 4. des § 14 Abs. 1 Z 1, wenn der Besitz der vorgeschriebenen Lenkberechtigung nicht glaubhaft gemacht werden kann oder
wenn die Lenkberechtigung gemäß §§ 24 bis 26 entzogen oder der Führerschein gemäß § 39 vorläufig abgenommen wurde, 5. des § 30 Abs. 1 […], 6. des § 14 Abs. 1a (Nichtbeachtung von Auflagen beim Lenken von Kraftfahrzeugen), wenn durch die Nichtbeachtung von
Auflagen die Verkehrssicherheit gefährdet wird.“

§ 38 Abs 2 FSG: „Zu diesem Zweck sind erforderlichenfalls, je nach Lage des Falles und Art des Fahrzeuges oder der Beladung, Zwangsmaßnahmen, wie etwa Abnahme der Fahrzeugschlüssel, Absperren oder Einstellen des Fahrzeuges, Anbringen von technischen Sperren
und dergleichen anzuwenden. Solche Zwangsmaßnahmen sind unverzüglich aufzuheben, wenn der Grund für ihre Anwendung weggefallen ist oder wenn eine andere Person, bei der keine Hinderungsgründe gegeben sind, beabsichtigt, das Fahrzeug in Betrieb zu nehmen und
zu lenken.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verwandte Bestimmungen

Die Strafen für das Lenken trotz Abnahme stehen in `FSG/Strafen37`. Ob die Behörde danach die Lenkberechtigung entzieht, regeln die §§ 24 bis 29 FSG (`FSG/Entziehung`); dort beginnt die Entziehungsdauer, wenn der Führerschein nicht ausgefolgt wurde, mit dem
Tag der Abnahme (§ 29 Abs 4 FSG). Die Alkoholgrenzwerte stehen in `StVO/Alkohol`.

## Rechtsprechung

* **VwGH 15. 9. 2026, Ro 2025/11/0013** (`ECLI:AT:VWGH:2026:RO2025110013.J03`): »In Bezug auf den Tatbestand des zweiten Satzes des § 39 Abs. 1 FSG (Alkoholisierung) ist maßgeblich, ob die einschreitenden Organe, insbesondere auf Grund eines unbedenklichen
  Messergebnisses mit einem entsprechend geeigneten und funktionstüchtigen Messgerät, im Einzelfall davon ausgehen konnten, dass die gesetzlichen Grenzwerte erreicht oder überschritten werden«.
* **VwGH 15. 9. 2026, Ro 2025/11/0013** (`ECLI:AT:VWGH:2026:RO2025110013.J01`): »Die vorläufige Abnahme des Führerscheines (gegen den Willen des Inhabers des Dokuments) nach § 39 FSG stellt eine Maßnahme unmittelbarer verwaltungsbehördlicher Befehlsgewalt
  und Zwangsgewalt dar«.
* **VwGH 15. 9. 2026, Ro 2025/11/0013** (`ECLI:AT:VWGH:2026:RO2025110013.J06`), zur Abnahme des Fahrzeugschlüssels: »Für die Rechtmäßigkeit dieser Maßnahme kommt es im vorliegenden Fall darauf an, ob die einschreitenden Organe des öffentlichen
  Sicherheitsdienstes, welche dem Revisionswerber den Führerschein abgenommen hatten, den begründeten Verdacht hegen durften, er werde dennoch - entgegen § 14 Abs. 1 Z 1 FSG - ein Kraftfahrzeug lenken«.
* **VwGH 10. 2. 2023, Ra 2022/11/0191** (`ECLI:AT:VWGH:2023:RA2022110191.L02`): »Ob es später zu einer Bestrafung wegen des Begehens einer Verwaltungsübertretung oder zur Entziehung der Lenkberechtigung kommt, ist für die Frage der Rechtmäßigkeit der
  vorläufigen Abnahme des Führerscheines nicht von Belang«; ebenda: »Die Entziehung der Lenkberechtigung ist auch dann möglich, wenn ein ursprünglich vorläufig abgenommener Führerschein später als drei Tage nach der Abnahme wieder ausgefolgt wurde«.
* **VwGH 9. 11. 2016, Ra 2016/11/0117** (`ECLI:AT:VWGH:2016:RA2016110117.L01`): Schon die Abfrage des Strafregisters leitet das Entziehungsverfahren ein.
* **LVwG NÖ 18. 6. 2025, LVwG-AV-612/002-2025** (`ECLI:AT:LVWGNI:2025:LVwG.AV.612.002.2025`): »Nach der Rsp des VwGH darf aus dem Wortlaut des § 39 Abs 3 FSG nicht geschlossen werden, dass die betreffende Person bei Stellung eines Antrages auf
  Wiederausfolgung des Führerscheines nach Ablauf von mehr als drei Tagen ab der Führerscheinabnahme keinen Anspruch auf Wiederausfolgung mehr haben könne«; anderes gilt, wenn dann ein Entziehungsverfahren anhängig ist. Ebenso LVwG Tirol 23. 9. 2026,
  LVwG-2026/20/2153-1 (`ECLI:AT:LVWGTI:2026:LVwG.2026.20.2153.1`).
* **LVwG NÖ 1. 6. 2021, LVwG-AV-843/001-2021** (`ECLI:AT:LVWGNI:2021:LVwG.AV.843.001.2021`): Ist ein Entziehungsverfahren eingeleitet und nicht abgeschlossen, ist der Antrag auf Ausfolgung abzuweisen.
* **LVwG Steiermark 16. 8. 2024, LVwG 42.4-2667/2024** (`ECLI:AT:LVWGST:2024:LVwG.42.4.2667.2024`): »Besteht für den Betroffenen aufgrund einer vorläufigen Abnahme eines Führerscheins iSd § 39 Abs 1 FSG ein Lenkverbot gemäß § 39 Abs 5 FSG, dann hat sich
  dieser bis zur Wiederausfolgung des Führerscheins daran zu halten, unabhängig davon, ob er die vorläufige Abnahme für gerechtfertigt hält«.
* **LVwG NÖ 31. 7. 2024, LVwG-M-26/001-2024** (`ECLI:AT:LVWGNI:2024:LVwG.M.26.001.2024`): Fahrräder sind keine Kraftfahrzeuge; § 39 Abs 1 setzt ein Kraftfahrzeug voraus.
* **LVwG Steiermark 9. 6. 2025, LVwG 20.33-158/2025** (`ECLI:AT:LVWGST:2025:LVwG.20.33.158.2025`): »Um Zwangsmaßnahmen gemäß § 38 Abs 1 Z 6 FSG, nämlich die Hinderung am Lenken oder an der Inbetriebnahme eines Fahrzeuges, zu setzen, bedarf es neben der
  Nichtbeachtung von Auflagen beim Lenken von Kraftzeugen zusätzlich der damit verbundenen Gefährdung der Verkehrssicherheit«.

Abgefragt am 27. 12. 2026: VwGH zu „FSG 1997 §39“ (37 Treffer), „FSG 1997 §38“ (1), LVwG zu „FSG 1997 §39“ (60, die ersten 50 nach Normen durchgesehen) und „§38“ (9), VfGH zu „FSG 1997 §39“ (0 in den Rechtssätzen; die Volltextsuche findet zwei
Entscheidungen, darunter G95/02 vom 19. 6. 2002 zu einem Individualantrag, nicht gelesen), OGH laut Paketvorbereitung zu „FSG §38“ und „§39“ je 0.

## Befunde

**Befund:** Zwischen 0,5 und 0,8 Promille allein nimmt der zweite Satz den Führerschein nicht ab (`fsg_abnahme_alkohol`).

**Befund:** Wurde der Führerschein wegen Erregung oder Übermüdung abgenommen, gibt es ihn zurück, wenn die volle Herrschaft rechtzeitig wiedererlangt ist. Ob das noch am übernächsten Tag genügt, hängt davon ab, ob der Tag der Abnahme mitzählt
(`fsg_abnahme_zwei_tage`).

**Befund:** Ein Antrag auf Ausfolgung nach mehr als drei Tagen ist nach der Rechtsprechung nicht verspätet, solange kein Entziehungsverfahren läuft (`fsg_abnahme_antrag`).

## Spannungen

### Lenkverbot nach der Abnahme ohne Entziehungsverfahren
**Art:** Einschränkung

**Wortlaut:** § 39 Abs 5: „Das Lenken von Kraftfahrzeugen, für die der Besitz einer Lenkberechtigung vorgeschrieben ist, vor der Wiederausfolgung des vorläufig abgenommenen Führerscheines […] ist unzulässig.“ (`NOR40277418`)

**Rechtsprechung:** LVwG NÖ 13. 9. 2022, LVwG-S-1816/001-2022 (`ECLI:AT:LVWGNI:2022:LVwG.S.1816.001.2022`): »Nur bei einem eingeleiteten Entziehungsverfahren iSd § 39 Abs 3 FSG bleibt der Führerschein […] bis zu dessen Abschluss iSd § 39 Abs 5 FSG
„vorläufig abgenommen“«, nicht aber, wenn ein solches gar nicht eingeleitet und lediglich kein Antrag auf Wiederausfolgung gestellt wurde.

**Modell:** Bis zum Ablauf der drei Tage verboten, danach ohne Entziehungsverfahren `offen`, mit Verfahren weiter verboten (`lenkverbot`, Satz `fsg_abnahme_lenkverbot`).

**Wortlautfragen ohne eigenen Rechtssatz** (nicht als Spannung geführt):

* Ob der Tag der Abnahme bei den zwei und den drei Tagen mitzählt (‚gerechnet vom Tage der vorläufigen Abnahme‘), ist nach dem Wortlaut offen. Das Modell führt beide Lesarten und antwortet an dem Tag, an dem sie auseinandergehen, `offen`.
* Abs 2 verlangt die Rückgabe, ‚wenn‘ die Herrschaft wiedererlangt ist; ob die Organe oder die Behörde sie ausfolgen, sagt er nicht.

## Annahmen

Ob der Zustand deutlich zu erkennen ist, ob ein Entziehungsverfahren läuft und ob eine Zwangsmaßnahme erforderlich ist, sind Eingaben. Die Messung ist nach dem Stand der Organe als richtig angenommen.

## Nicht modelliert

* @nicht-modelliert 10012723/p39/abs1a/satz1: Eintragung der Abnahme ins Führerscheinregister, Aufgabe der Organe.
* @nicht-modelliert 10012723/p39/abs6: Erstreckung auf vorläufige Führerscheine; die Funktionen gelten dafür gleich.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 38, 39 FSG (vorläufige Abnahme, Zwangsmaßnahmen) | `fsg_abnahme_alkohol`, `fsg_abnahme_zustand`, `fsg_abnahme_entzug`, `fsg_abnahme_tempo`, `fsg_abnahme_nicht_mitgefuehrt`, `fsg_abnahme_zwei_tage`, `fsg_abnahme_antrag`, `fsg_abnahme_uebermittlung`, `fsg_abnahme_lenkverbot`, `fsg_abnahme_hindern`, `fsg_abnahme_aufheben`, `fsg_abnahme_stichtage`

set_option autoImplicit false

namespace AustrianLawLean.FSG.VorlaeufigeAbnahme39

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung
open AustrianLawLean.StVO.Alkohol (Messung erreicht)

/-- Was die Organe tun müssen oder dürfen. `keine` heißt: nach diesem Satz keine Abnahme. -/
inductive Befugnis where
  | pflicht
  | ermessen
  | keine
  | offen
  deriving DecidableEq, Repr

/-- Die Lage bei der Kontrolle. -/
structure Befund where
  /-- Ein Kraftfahrzeug, nicht etwa ein Fahrrad. -/
  kraftfahrzeug : Bool
  /-- Gelenkt, in Betrieb genommen oder versucht, in Betrieb zu nehmen. -/
  gelenktOderVersucht : Bool
  /-- Aus dem Verhalten ist deutlich zu erkennen, dass die volle Herrschaft über Geist und Körper fehlt. -/
  zustandErkennbar : Wertung
  /-- Das Messergebnis, wenn gemessen wurde. -/
  messung : Option Messung
  /-- Übertretung nach § 99 Abs 1 lit b oder c StVO (etwa Verweigerung). -/
  verweigert : Bool

/-- Ist die Grenze von 0,8 Promille oder 0,4 mg/l erreicht? -/
def grenzeErreicht (m : Option Messung) : Bool :=
  match m with
  | none => false
  | some m => erreicht m .nullKommaAcht

/-- § 39 Abs 1 Satz 1 und 2: Abnahme wegen Zustands, Alkohols oder Verweigerung.

* @key 10012723/p39/abs1/satz1
* @key 10012723/p39/abs1/satz2 -/
def abnahmeWegenZustand (b : Befund) (tag : Datum) : Befugnis :=
  if tag.lt ⟨2013, 1, 19⟩ then .offen
  else if !(b.kraftfahrzeug && b.gelenktOderVersucht) then .keine
  else if grenzeErreicht b.messung || b.verweigert then .pflicht
  else match b.zustandErkennbar with
    | .ja => .pflicht
    | .offen => .offen
    | .nein => .keine

/-- § 39 Abs 1 Satz 3: Abnahme bei vollstreckbarer Entziehung oder vollstreckbarem Lenkverbot. Bis 31. August 2026 nur, wenn die Dokumente nicht abgeliefert wurden.

* @key 10012723/p39/abs1/satz3 -/
def abnahmeWegenEntzug (vollstreckbar abgeliefert : Bool) (tag : Datum) : Befugnis :=
  if tag.lt ⟨2013, 1, 19⟩ then .offen
  else if !vollstreckbar then .keine
  else if !(tag.lt ⟨2026, 9, 1⟩) then .pflicht
  else if abgeliefert then .keine else .pflicht

/-- § 39 Abs 1 Satz 4: Abnahme eines weiteren Dokuments, obwohl bereits eines abgenommen und nicht ausgefolgt wurde. Seit 1. September 2026.

* @key 10012723/p39/abs1/satz4 -/
def abnahmeZweitdokument (weiteresDokument bereitsAbgenommen ausgefolgt : Bool) (tag : Datum) : Befugnis :=
  if tag.lt ⟨2026, 9, 1⟩ then .offen
  else if weiteresDokument && bereitsAbgenommen && !ausgefolgt then .pflicht else .keine

/-- § 39 Abs 1 Satz 5: Abnahme wegen einer technisch festgestellten Geschwindigkeitsüberschreitung, die mit einer Entziehung geahndet wird. Seit 1. September 2023 Pflicht, davor Ermessen.

* @key 10012723/p39/abs1/satz5 -/
def abnahmeWegenTempo (technischFestgestellt entziehungsrelevant : Bool) (tag : Datum) : Befugnis :=
  if tag.lt ⟨2013, 1, 19⟩ then .offen
  else if !(technischFestgestellt && entziehungsrelevant) then .keine
  else if tag.lt ⟨2023, 9, 1⟩ then .ermessen else .pflicht

/-- § 39 Abs 1 Satz 6: Die Bescheinigung nennt die Gründe und belehrt über die Schritte zur Wiedererlangung.

* @key 10012723/p39/abs1/satz6 -/
def bescheinigungVollstaendig (gruende belehrung : Bool) : Bool := gruende && belehrung

/-- § 39 Abs 1a Satz 2 und 3: Der nicht mitgeführte Führerschein gilt mit der ausgefolgten Bescheinigung als vorläufig abgenommen.

* @key 10012723/p39/abs1a/satz2
* @key 10012723/p39/abs1a/satz3 -/
def nichtMitgefuehrtGiltAlsAbgenommen (voraussetzungenLiegenVor bescheinigungAusgefolgt : Bool) (tag : Datum) : Wertung :=
  FSG.Stichtag.seit ⟨2022, 10, 18⟩ tag (if voraussetzungenLiegenVor && bescheinigungAusgefolgt then .ja else .nein)

/-- Tage vom Tag der Abnahme bis `tag`. `none`, wenn `tag` davor liegt. -/
def tageSeit (abnahme tag : Datum) : Option Nat := if tag.lt abnahme then none else some (tag.toTag - abnahme.toTag)

/-- § 39 Abs 2 zweiter Halbsatz: Ist der wegen Erregung oder Übermüdung abgenommene Führerschein zurückzugeben, weil die volle Herrschaft am `wiedererlangt` zurück war? Zählt der Abnahmetag nicht mit, reicht der übernächste Tag, sonst nur der nächste.

* @key 10012723/p39/abs2 -/
def zurueckNachZweiTagen (erregungOderErmuedung : Bool) (abnahme wiedererlangt : Datum) : Wertung :=
  if abnahme.lt ⟨2013, 1, 19⟩ then .offen
  else if !erregungOderErmuedung then .nein
  else match tageSeit abnahme wiedererlangt with
    | none => .offen
    | some n => if n ≤ 1 then .ja else if n = 2 then .offen else .nein

/-- Die Antwort der Behörde auf den Antrag auf Ausfolgung. -/
inductive Ausfolgung where
  /-- Auszufolgen. `binnenFrist`: Der Antrag kam innerhalb der drei Tage des Abs 3; danach stützt sich die Ausfolgung auf die Rechtsprechung. -/
  | ausfolgen (binnenFrist : Wertung)
  | nichtAusfolgen
  | offen
  deriving DecidableEq, Repr

/-- § 39 Abs 3: Antrag auf Ausfolgung. Läuft ein Entziehungsverfahren, gibt es den Führerschein nicht zurück; ohne Verfahren auch nach mehr als drei Tagen.

* @key 10012723/p39/abs3 -/
def ausfolgungAufAntrag (abnahme antrag : Datum) (entziehungsverfahren : Wertung) : Ausfolgung :=
  if abnahme.lt ⟨2013, 1, 19⟩ then .offen
  else match tageSeit abnahme antrag, entziehungsverfahren with
    | none, _ => .offen
    | _, .ja => .nichtAusfolgen
    | _, .offen => .offen
    | some n, .nein => .ausfolgen (if n ≤ 2 then .ja else if n = 3 then .offen else .nein)

/-- § 39 Abs 4: Muss der Führerschein der Wohnsitzbehörde übermittelt werden? Ja, wenn er nicht ausgefolgt ist und entweder kein Verfahren eingeleitet wird oder die drei Tage abgelaufen sind.

* @key 10012723/p39/abs4 -/
def uebermittlungAnWohnsitzbehoerde (ausgefolgt : Bool) (entziehungsverfahren : Wertung) (abnahme tag : Datum) : Wertung :=
  if ausgefolgt then .nein
  else match tageSeit abnahme tag with
    | none => .offen
    | some n => Wertung.oder (Wertung.nicht entziehungsverfahren) (if n ≤ 2 then .nein else if n = 3 then .offen else .ja)

/-- § 39 Abs 5: Ist das Lenken der betroffenen Fahrzeuge verboten? `ja`, solange nicht ausgefolgt; ohne Entziehungsverfahren nach Ablauf der drei Tage `offen` (Spannung).

* @key 10012723/p39/abs5 -/
def lenkverbot (ausgefolgt : Bool) (entziehungsverfahren : Wertung) (abnahme tag : Datum) : Wertung :=
  if ausgefolgt then .nein
  else match tageSeit abnahme tag with
    | none => .offen
    | some n => if decide (4 ≤ n) && entziehungsverfahren == .nein then .offen else .ja

/-- Die Gründe, aus denen die Organe nach § 38 Abs 1 am Lenken hindern dürfen. -/
inductive Hindernis where
  /-- § 1 Abs 3: ohne Lenkberechtigung für die Klasse. -/
  | ohneLenkberechtigung
  /-- § 23 Abs 5 letzter Satz: Moped oder Leichtkraftfahrzeug ohne Wohnsitz in Österreich ohne Berechtigung. -/
  | ohneWohnsitzOhneBerechtigung
  /-- § 1 Abs 5: vor dem Mindestalter. -/
  | unterMindestalter
  /-- § 14 Abs 1 Z 1: Führerschein nicht dabei. -/
  | ohneFuehrerschein (besitzGlaubhaft entzogenOderAbgenommen : Bool)
  /-- § 30 Abs 1: trotz Lenkverbots mit ausländischer Berechtigung. -/
  | lenkverbot30
  /-- § 14 Abs 1a: Auflage nicht beachtet. -/
  | auflage (gefaehrdetVerkehrssicherheit : Wertung)

/-- § 38 Abs 1: Dürfen die Organe jemanden hindern, weil er durch das Lenken eine Übertretung begeht oder begehen würde? Sie sind berechtigt, nicht verpflichtet.

* @key 10012723/p38/abs1/satz1
* @key 10012723/p38/abs1/z1
* @key 10012723/p38/abs1/z2
* @key 10012723/p38/abs1/z3
* @key 10012723/p38/abs1/z4
* @key 10012723/p38/abs1/z5
* @key 10012723/p38/abs1/z6 -/
def darfHindern (h : Hindernis) (tag : Datum) : Wertung :=
  if tag.lt ⟨2013, 1, 19⟩ then .offen
  else match h with
    | .ohneLenkberechtigung => .ja
    | .ohneWohnsitzOhneBerechtigung => .ja
    | .unterMindestalter => .ja
    | .ohneFuehrerschein glaubhaft entzogen => if !glaubhaft || entzogen then .ja else .nein
    | .lenkverbot30 => .ja
    | .auflage g => FSG.Stichtag.seit ⟨2019, 9, 1⟩ tag g

/-- § 38 Abs 2 Satz 1: Zwangsmaßnahmen wie Schlüsselabnahme nur, wenn gehindert werden darf und sie erforderlich sind.

* @key 10012723/p38/abs2/satz1 -/
def zwangsmassnahmeZulaessig (h : Hindernis) (erforderlich : Wertung) (tag : Datum) : Wertung :=
  Wertung.und (darfHindern h tag) erforderlich

/-- § 38 Abs 2 Satz 2: Die Maßnahme ist unverzüglich aufzuheben, wenn der Grund weg ist oder eine andere geeignete Person fahren will.

* @key 10012723/p38/abs2/satz2 -/
def zwangsmassnahmeAufheben (grundWeggefallen andereGeeignetePersonWillLenken : Bool) : Bool :=
  grundWeggefallen || andereGeeignetePersonWillLenken

private def heute : Datum := ⟨2026, 12, 27⟩
private def niemand : Befund := ⟨true, true, .nein, none, false⟩

/-- Grenzen beim Alkohol: 0,8 Promille Blut oder 0,4 mg/l Atemluft verpflichten, darunter allein nicht. -/
theorem fsg_abnahme_alkohol :
    abnahmeWegenZustand { niemand with messung := some (.blut 80) } heute = .pflicht ∧
    abnahmeWegenZustand { niemand with messung := some (.blut 79) } heute = .keine ∧
    abnahmeWegenZustand { niemand with messung := some (.atemluft 40) } heute = .pflicht ∧
    abnahmeWegenZustand { niemand with messung := some (.atemluft 39) } heute = .keine ∧
    abnahmeWegenZustand { niemand with verweigert := true } heute = .pflicht := by decide

/-- Zustand, kein Kraftfahrzeug, kein Lenken, Stichtag. -/
theorem fsg_abnahme_zustand :
    abnahmeWegenZustand { niemand with zustandErkennbar := .ja } heute = .pflicht ∧
    abnahmeWegenZustand { niemand with zustandErkennbar := .offen } heute = .offen ∧
    abnahmeWegenZustand niemand heute = .keine ∧
    abnahmeWegenZustand { niemand with zustandErkennbar := .ja, kraftfahrzeug := false } heute = .keine ∧
    abnahmeWegenZustand { niemand with zustandErkennbar := .ja, gelenktOderVersucht := false } heute = .keine ∧
    abnahmeWegenZustand { niemand with zustandErkennbar := .ja } ⟨2013, 1, 18⟩ = .offen := by decide

/-- Entzug und Zweitdokument: die Ablieferungsklausel galt bis 31. August 2026. -/
theorem fsg_abnahme_entzug :
    abnahmeWegenEntzug true true heute = .pflicht ∧ abnahmeWegenEntzug true true ⟨2026, 8, 31⟩ = .keine ∧
    abnahmeWegenEntzug true false ⟨2026, 8, 31⟩ = .pflicht ∧ abnahmeWegenEntzug false false heute = .keine ∧
    abnahmeZweitdokument true true false heute = .pflicht ∧ abnahmeZweitdokument true true true heute = .keine ∧
    abnahmeZweitdokument true true false ⟨2026, 8, 31⟩ = .offen := by decide

/-- Geschwindigkeit: seit 1. September 2023 Pflicht, davor Ermessen, nur bei Messung mit Technik und entziehungsrelevant. -/
theorem fsg_abnahme_tempo :
    abnahmeWegenTempo true true ⟨2023, 9, 1⟩ = .pflicht ∧ abnahmeWegenTempo true true ⟨2023, 8, 31⟩ = .ermessen ∧
    abnahmeWegenTempo false true heute = .keine ∧ abnahmeWegenTempo true false heute = .keine ∧
    bescheinigungVollstaendig true true = true ∧ bescheinigungVollstaendig true false = false := by decide

/-- Nicht mitgeführt: die Bescheinigung wirkt wie die Abnahme. -/
theorem fsg_abnahme_nicht_mitgefuehrt :
    nichtMitgefuehrtGiltAlsAbgenommen true true heute = .ja ∧ nichtMitgefuehrtGiltAlsAbgenommen true false heute = .nein ∧
    nichtMitgefuehrtGiltAlsAbgenommen true true ⟨2022, 10, 17⟩ = .offen := by decide

/-- Zwei Tage: am nächsten Tag ja, am übernächsten offen, am dritten nein; nur wegen Erregung oder Übermüdung. -/
theorem fsg_abnahme_zwei_tage :
    zurueckNachZweiTagen true ⟨2026, 12, 27⟩ ⟨2026, 12, 28⟩ = .ja ∧ zurueckNachZweiTagen true ⟨2026, 12, 27⟩ ⟨2026, 12, 29⟩ = .offen ∧
    zurueckNachZweiTagen true ⟨2026, 12, 27⟩ ⟨2026, 12, 30⟩ = .nein ∧ zurueckNachZweiTagen false ⟨2026, 12, 27⟩ ⟨2026, 12, 28⟩ = .nein ∧
    zurueckNachZweiTagen true ⟨2026, 12, 27⟩ ⟨2026, 12, 26⟩ = .offen := by decide +kernel

/-- Antrag auf Ausfolgung: ohne Verfahren auch verspätet, mit Verfahren nicht. -/
theorem fsg_abnahme_antrag :
    ausfolgungAufAntrag ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ .nein = .ausfolgen .ja ∧ ausfolgungAufAntrag ⟨2026, 12, 1⟩ ⟨2026, 12, 4⟩ .nein = .ausfolgen .offen ∧
    ausfolgungAufAntrag ⟨2026, 12, 1⟩ ⟨2026, 12, 5⟩ .nein = .ausfolgen .nein ∧ ausfolgungAufAntrag ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ .ja = .nichtAusfolgen ∧
    ausfolgungAufAntrag ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ .offen = .offen := by decide +kernel

/-- Übermittlung an die Wohnsitzbehörde. -/
theorem fsg_abnahme_uebermittlung :
    uebermittlungAnWohnsitzbehoerde false .nein ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ = .ja ∧
    uebermittlungAnWohnsitzbehoerde false .ja ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ = .nein ∧
    uebermittlungAnWohnsitzbehoerde false .ja ⟨2026, 12, 1⟩ ⟨2026, 12, 5⟩ = .ja ∧
    uebermittlungAnWohnsitzbehoerde false .ja ⟨2026, 12, 1⟩ ⟨2026, 12, 4⟩ = .offen ∧
    uebermittlungAnWohnsitzbehoerde true .nein ⟨2026, 12, 1⟩ ⟨2026, 12, 9⟩ = .nein := by decide +kernel

/-- Lenkverbot: bis zur Ausfolgung; ohne Verfahren nach den drei Tagen offen. -/
theorem fsg_abnahme_lenkverbot :
    lenkverbot false .nein ⟨2026, 12, 1⟩ ⟨2026, 12, 1⟩ = .ja ∧ lenkverbot false .nein ⟨2026, 12, 1⟩ ⟨2026, 12, 4⟩ = .ja ∧
    lenkverbot false .nein ⟨2026, 12, 1⟩ ⟨2026, 12, 5⟩ = .offen ∧ lenkverbot false .ja ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = .ja ∧
    lenkverbot false .offen ⟨2026, 12, 1⟩ ⟨2026, 12, 30⟩ = .ja ∧ lenkverbot true .nein ⟨2026, 12, 1⟩ ⟨2026, 12, 2⟩ = .nein := by decide +kernel

/-- Hinderungsgründe nach § 38: Führerschein vergessen allein genügt nicht; Auflagen nur bei Gefährdung und seit 1. September 2019. -/
theorem fsg_abnahme_hindern :
    darfHindern .ohneLenkberechtigung heute = .ja ∧ darfHindern .ohneWohnsitzOhneBerechtigung heute = .ja ∧
    darfHindern .unterMindestalter heute = .ja ∧ darfHindern .lenkverbot30 heute = .ja ∧
    darfHindern (.ohneFuehrerschein true false) heute = .nein ∧ darfHindern (.ohneFuehrerschein false false) heute = .ja ∧
    darfHindern (.ohneFuehrerschein true true) heute = .ja ∧ darfHindern (.auflage .ja) heute = .ja ∧
    darfHindern (.auflage .nein) heute = .nein ∧ darfHindern (.auflage .ja) ⟨2019, 8, 31⟩ = .offen ∧
    darfHindern (.auflage .ja) ⟨2019, 9, 1⟩ = .ja := by decide

/-- Zwangsmaßnahmen: erforderlich sein müssen sie, und sie enden, sobald der Grund weg ist oder ein geeigneter Fahrer da ist. -/
theorem fsg_abnahme_aufheben :
    zwangsmassnahmeZulaessig .ohneLenkberechtigung .nein heute = .nein ∧ zwangsmassnahmeZulaessig .ohneLenkberechtigung .ja heute = .ja ∧
    zwangsmassnahmeAufheben true false = true ∧ zwangsmassnahmeAufheben false true = true ∧ zwangsmassnahmeAufheben false false = false := by decide

/-- Die Stichtage: am Tag selbst gilt die neue Regel. -/
theorem fsg_abnahme_stichtage :
     abnahmeWegenZustand { niemand with zustandErkennbar := .ja } ⟨2013, 1, 19⟩ = .pflicht ∧
    abnahmeWegenEntzug true false ⟨2013, 1, 19⟩ = .pflicht ∧ abnahmeWegenEntzug true false ⟨2013, 1, 18⟩ = .offen ∧
    abnahmeWegenEntzug true true ⟨2026, 9, 1⟩ = .pflicht ∧ abnahmeZweitdokument true true false ⟨2026, 9, 1⟩ = .pflicht ∧
    abnahmeWegenTempo true true ⟨2013, 1, 19⟩ = .ermessen ∧ abnahmeWegenTempo true true ⟨2013, 1, 18⟩ = .offen ∧
    nichtMitgefuehrtGiltAlsAbgenommen true true ⟨2022, 10, 18⟩ = .ja ∧
    zurueckNachZweiTagen true ⟨2013, 1, 19⟩ ⟨2013, 1, 19⟩ = .ja ∧ zurueckNachZweiTagen true ⟨2013, 1, 18⟩ ⟨2013, 1, 18⟩ = .offen ∧
    ausfolgungAufAntrag ⟨2013, 1, 19⟩ ⟨2013, 1, 19⟩ .nein = .ausfolgen .ja ∧ ausfolgungAufAntrag ⟨2013, 1, 18⟩ ⟨2013, 1, 19⟩ .nein = .offen ∧
    darfHindern .lenkverbot30 ⟨2013, 1, 19⟩ = .ja ∧ darfHindern .lenkverbot30 ⟨2013, 1, 18⟩ = .offen ∧
    lenkverbot false .nein ⟨2026, 12, 2⟩ ⟨2026, 12, 1⟩ = .offen ∧ uebermittlungAnWohnsitzbehoerde false .nein ⟨2026, 12, 2⟩ ⟨2026, 12, 1⟩ = .offen ∧
    uebermittlungAnWohnsitzbehoerde false .ja ⟨2026, 12, 1⟩ ⟨2026, 12, 3⟩ = .nein := by decide +kernel

end AustrianLawLean.FSG.VorlaeufigeAbnahme39
