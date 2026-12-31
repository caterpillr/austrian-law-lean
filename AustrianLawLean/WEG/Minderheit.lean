import AustrianLawLean.WEG.Frist
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.WEG.Beschluss
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020

/-!
# Willensbildung und Minderheitsrechte (§§ 24 bis 25, 29, 30 WEG 2002)

Fassung: RIS, geltende Fassung am 4. Dezember 2026, CC BY 4.0, alle in Kraft seit 1. Juli 2022. § 24
(`NOR40240614`), § 25 (`NOR40240625`), § 29 (`NOR40240617`), § 30 (`NOR40240618`). Das Modul schließt an
`WEG.Beschluss` an (Mehrheit nach § 24 Abs 4).

Zitate:
* **§ 24 Abs 1 Satz 2 WEG 2002:** „Ein Beschluss ist - mit der sich aus Abs. 6 ergebenden Einschränkung -
  erst wirksam, nachdem allen Wohnungseigentümern Gelegenheit zur Äußerung gegeben worden ist; bis dahin
  ist ein Wohnungseigentümer an seine bereits abgegebene Erklärung nicht gebunden.“
* **§ 24 Abs 2 Satz 2 WEG 2002:** „Weist der für den Wohnungseigentümer Einschreitende seine
  Vertretungsbefugnis nicht durch eine darauf gerichtete, höchstens drei Jahre alte, schriftliche
  Vollmacht oder durch eine dieses Einschreiten umfassende Vorsorgevollmacht oder eine gewählte
  Erwachsenenvertretung nach, so ist sein Handeln nur wirksam, wenn es vom Wohnungseigentümer nachträglich
  binnen 14 Tagen schriftlich genehmigt wird.“
* **§ 24 Abs 3 WEG 2002:** „Ist Gegenstand der beabsichtigten Beschlussfassung ein Rechtsgeschäft,
  Rechtsverhältnis oder Rechtsstreit mit einem Wohnungseigentümer oder mit einer Person, mit der dieser
  durch ein familiäres oder wirtschaftliches Naheverhältnis verbunden ist, so steht diesem
  Wohnungseigentümer kein Stimmrecht zu.“
* **§ 24 Abs 6 WEG 2002:** „Jeder Wohnungseigentümer kann innerhalb eines Monats ab Anschlag eines
  Beschlusses der Eigentümergemeinschaft entsprechend Abs. 5 mit einem gegen die übrigen
  Wohnungseigentümer zu richtenden Antrag verlangen, dass die Rechtsunwirksamkeit des Beschlusses wegen
  formeller Mängel, Gesetzwidrigkeit oder Fehlens der erforderlichen Mehrheit gerichtlich festgestellt
  wird. Beschlüsse in Angelegenheiten der außerordentlichen Verwaltung können überdies nach § 29
  angefochten werden.“
* **§ 24 Abs 7 WEG 2002:** „Die den Wohnungseigentümern zustehenden Befugnisse zur Mitwirkung an der
  Entscheidungsfindung in der Eigentümergemeinschaft (Äußerungs- und Stimmrecht sowie Minderheitsrechte
  bei der Willensbildung der Eigentümergemeinschaft) können nicht vertraglich abbedungen werden.“
* **§ 25 Abs 1 Satz 3 WEG 2002:** „Darüber hinaus können mindestens drei Wohnungseigentümer, die
  zusammen mindestens ein Viertel der Anteile haben, vom Verwalter schriftlich unter Angabe eines
  wichtigen Grundes dafür die Einberufung der Eigentümerversammlung verlangen.“
* **§ 25 Abs 2 WEG 2002:** „Die Einberufung der Eigentümerversammlung und die dabei zur Beschlussfassung
  anstehenden Gegenstände sind jedem Wohnungseigentümer mindestens zwei Wochen vor dem Versammlungstermin
  schriftlich auf die in § 24 Abs. 5 beschriebene Weise zur Kenntnis zu bringen.“
* **§ 29 Abs 1 WEG 2002:** „Über Veränderungen an den allgemeinen Teilen der Liegenschaft, die über die in
  § 28 genannten Angelegenheiten hinausgehen, wie etwa nützliche Verbesserungen oder sonstige über die
  Erhaltung hinausgehende bauliche Veränderungen, entscheidet die Mehrheit der Wohnungseigentümer (§ 24
  Abs. 4), doch kann jeder der Überstimmten mit einem gegen die übrigen Wohnungseigentümer zu richtenden
  Antrag die gerichtliche Aufhebung des Mehrheitsbeschlusses verlangen. Die Antragsfrist beträgt drei
  Monate, bei unterbliebener Verständigung des Wohnungseigentümers von der beabsichtigten Beschlussfassung
  und von ihrem Gegenstand (§ 25 Abs. 2) hingegen sechs Monate und beginnt mit dem Anschlag des
  Beschlusses im Haus gemäß § 24 Abs. 5.“
* **§ 29 Abs 2 und 3 WEG 2002:** „Das Gericht hat den Mehrheitsbeschluss aufzuheben, wenn 1. die
  Veränderung den Antragsteller übermäßig beeinträchtigen würde oder 2. die Kosten der Veränderung -
  unter Berücksichtigung auch der in absehbarer Zeit anfallenden Erhaltungsarbeiten - nicht aus der
  Rücklage gedeckt werden könnten.“ und „Eine Aufhebung des Mehrheitsbeschlusses aus dem Grund des Abs. 2
  Z 2 hat nicht stattzufinden, wenn der nicht gedeckte Kostenanteil von der beschließenden Mehrheit
  getragen wird oder wenn es sich um eine Verbesserung handelt, die auch unter Berücksichtigung der
  fehlenden Kostendeckung in der Rücklage allen Wohnungseigentümern eindeutig zum Vorteil gereicht.“
* **§ 29 Abs 4 WEG 2002:** „Würde die Veränderung nur zu einer Beeinträchtigung des Antragstellers
  führen, die finanziell ausgeglichen werden kann, so hat das Gericht auszusprechen, dass die Veränderung
  nur gegen Entrichtung einer ziffernmäßig festzusetzenden angemessenen Entschädigung vorgenommen werden
  darf.“
* **§ 30 Abs 1 Z 1, 2 und 5 WEG 2002 (Auszug):** „Jeder Wohnungseigentümer kann - über die Rechte zur
  Anfechtung von Beschlüssen nach § 24 Abs. 6 und § 29 hinaus - mit einem gegen die übrigen
  Wohnungseigentümer, im Fall der Z 5 aber gegen den Verwalter zu richtenden Antrag die Entscheidung des
  Gerichts darüber verlangen, dass 1. Arbeiten im Sinne des § 28 Abs. 1 Z 1 binnen einer angemessenen
  Frist durchgeführt werden, 2. eine angemessene Rücklage gebildet oder der bereits festgelegte Beitrag
  zur Bildung der Rücklage angemessen erhöht oder gemindert wird, […] 5. dem Verwalter bei Verstößen
  gegen § 20 Abs. 2 bis 7 die Einhaltung dieser Pflichten aufgetragen oder der Verwaltungsvertrag wegen
  grober Verletzung der Pflichten des Verwalters aufgelöst wird (§ 21 Abs. 3), 6. ein Verwalter (§§ 19
  ff.) oder ein vorläufiger Verwalter (§ 23) bestellt wird, […]“ (weiter Z 3, 4 und 7 bis 9: Raten bei
  Erhaltungsarbeiten, Feuer- und Haftpflichtversicherung, Hausordnung, Gemeinschaftsordnung,
  Stellplatzmiete).
* **§ 30 Abs 2 Satz 1 WEG 2002:** „Wenn ein einzelner Wohnungseigentümer die Mehrheit der Stimmen (§ 24
  Abs. 4) hat und zum unverhältnismäßigen Nachteil eines anderen Wohnungseigentümers Maßnahmen trifft
  oder unterlässt beziehungsweise dem Verwalter aufträgt oder untersagt, kann der andere dagegen mit einem
  gegen den Mehrheitseigentümer zu richtenden Antrag - im Fall einer bereits getroffenen oder
  aufgetragenen Maßnahme innerhalb von drei Monaten ab deren Erkennbarkeit - das Gericht anrufen, auch
  wenn es sich nur um eine Maßnahme der ordentlichen Verwaltung (§ 28 Abs. 1) handelt.“

Quelle: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "WEG §24"` und `"WEG §30"` (Justiz); Kernbestimmung § 24.
* **RS0108769** (ECLI:AT:OGH0002:1997:RS0108769, zu WEG 1975 § 13b Abs 3 und WEG 2002 § 24): »Beim
  schriftlichen Umlaufbeschluss kommt die Entscheidung erst dann zustande, wenn auch dem letzten
  Miteigentümer die Gelegenheit zur Äußerung geboten wurde, […]« Eine getrennte schriftliche Verständigung
  vorab sei nicht jedenfalls nötig. Das Modell macht nur die Gelegenheit zur Äußerung für alle zur
  Voraussetzung (siehe `Pruefungen.Umlaufbeschluss`).
* **RS0112201** (ECLI:AT:OGH0002:1999:RS0112201): »Ob ein Formfehler die Mitwirkungsbefugnisse einzelner
  Miteigentümer beeinträchtigen konnte und damit den Mehrheitsbeschluss unwirksam macht, hängt von den
  Umständen des Einzelfalls ab.« Ein Formfehler führt also nicht stets zur Unwirksamkeit; das Modell sagt
  deshalb nur, dass formelle Mängel ein Grund sind, die Rechtsunwirksamkeit feststellen zu lassen.
* **RS0118450** (ECLI:AT:OGH0002:2003:RS0118450, zu WEG 1975 § 13b Abs 4 und WEG 2002 § 24 Abs 6): »Besteht der Anschein (Rechtsschein) eines Mehrheitsbeschlusses, ist eine fristgerechte Anfechtung erforderlich, bei deren Unterbleiben der Mangel heilt. Besteht ein solcher Anschein nicht - wie etwa dann, wenn die Minderheit unter Ausschluss der Mehrheit einen Beschluss fasst - ist unheilbare Nichtigkeit anzunehmen.« Gerechnet in `befristetAnfechtbar`.
* **RS0118451** (ECLI:AT:OGH0002:2003:RS0118451): »Ob der Anschein eines Mehrheitsbeschlusses gegeben ist, hängt von den Umständen des Einzelfalles ab. In Zweifelsfällen ist bei der Zulässigkeit des Außerstreitverfahrens zur Erleichterung einer Klarstellung Großzügigkeit angebracht; bei der Abgrenzung zwischen nichtigen und anfechtbaren Beschlüssen wird sodann im Zweifel im Interesse der Rechtssicherheit für (befristete) Anfechtbarkeit zu entscheiden sein.«
* **RS0122302** (ECLI:AT:OGH0002:2007:RS0122302): »Ein solcher Beschluss kann nach Ablauf der einmonatigen Anfechtungsfrist nicht mehr aus den in § 24 Abs 6 WEG 2002 genannten Gründen (wozu auch die angebliche Verfehlung des vertraglich vorgesehenen Erfordernisses der Einstimmigkeit gehört) angefochten werden. Die gleichzeitige Geltendmachung eines Anfechtungsgrundes nach § 29 WEG führt nicht zur Verlängerung der Anfechtungsfrist aufgrund formeller Mängel.«
* **RS0109262** (ECLI:AT:OGH0002:1997:RS0109262, zu WEG 1975 § 14, § 15 und WEG 2002 §§ 17, 24): »Ein die Benützung gemeinsamer Teile und Anlagen der Liegenschaft regelnder Beschluss der Mehrheit der Miteigentümer konnte vor Inkrafttreten des 3. WÄG keine Bindung der Überstimmten bewirken und kann es auch nach der neuen Rechtslage nicht.« (nicht modelliert; nur auf der Seite zum Entscheidungsbaum).
* **RS0130029** (ECLI:AT:OGH0002:2015:RS0130029): Maßgeblich für den Gegenstand des Beschlusses ist »nur der
  schriftlich zur Kenntnis gebrachte Text des Beschlusses«; ein vom Wortlaut abweichender subjektiver
  Parteiwille ist irrelevant.
* **RS0121904** (ECLI:AT:OGH0002:2007:RS0121904, zu § 30): Besteht die Willensbildung in einem Willensakt des Mehrheitseigentümers und kommt es zu einer fristauslösenden Bekanntmachung, richtet sich die Bekämpfung »formell nach Beschlussrecht (und zunächst nicht nach § 30 Abs 2 WEG)«. Das Modell prüft
  deshalb die Frist von § 30 Abs 2 getrennt und nicht gegen die des § 24 Abs 6.
* **1 Ob 55/13i** (11. April 2013, ECLI:AT:OGH0002:2013:0010OB00055.13I.0411.000, zur Verjährung nach § 1489 ABGB, **Anwendung** auf das WEG): Für alle
  materiellrechtlichen Fristen des Privatrechts gelten § 903 Satz 3 ABGB und Art 5 EuFrÜb (`antragsfristEnde`).
* **5 Ob 183/24h** (ECLI:AT:OGH0002:2024:0050OB00183.24H.1218.000, RS0135296): Die Frist des § 24 Abs 6 ist eine
  materiell-rechtliche Ausschlussfrist; sie läuft ab dem tatsächlichen Anschlag, auch wenn der Anschlag einen falschen Tag nennt.

## Befunde

* **Anfechtungsfristen (`monatsfrist_ab_anschlag`, `frist_verlaengert_sich`):** Die Frist des § 24 Abs 6
  (ein Monat) und die des § 29 (drei Monate, sechs bei unterbliebener Verständigung) laufen ab dem
  Anschlag des Beschlusses im Haus, nicht ab der Übersendung oder Kenntnis. Der Anschlag am 31. Jänner
  gibt rechnerisch Zeit bis zum letzten Februartag; 2027 ist das ein Sonntag, die Frist endet am 1. März
  (**Anwendung** von § 903 ABGB und Art 5 EuFrÜb, `antragsfristEnde`).
* **Zwei Wege zum Gericht (`zwei_fristen_zwei_wege`):** Bei außerordentlicher Verwaltung kann auch noch
  nach Ablauf des einen Monats nach § 24 Abs 6 binnen drei Monaten nach § 29 angefochten werden, aber nur
  aus den Gründen des § 29 Abs 2.
* **Die Rücklage entscheidet (`aufhebung_beispiele`, `ruecklage_geht_vor_entschaedigung`):** Wird der nicht
  gedeckte Kostenanteil von der Mehrheit getragen, bleibt der Beschluss, auch bei zu kleiner Rücklage.
  Ist er nicht gedeckt und trägt ihn niemand, ist aufzuheben, auch wenn die Beeinträchtigung finanziell
  ausgleichbar wäre (Abs 2 „oder“; Abs 4 gilt nur, wenn die Veränderung „nur“ zu einer ausgleichbaren
  Beeinträchtigung führt).
* **Entschädigung auch ohne Übermaß (`aufhebung_beispiele`):** Abs 4 nennt „eine Beeinträchtigung“, nicht
  eine übermäßige. Ein ausgleichbarer Nachteil führt ohne Kostengrund zur Entschädigung.
* **Viertel plus drei (`einberufung_verlangen`):** Auch ein Viertel der Anteile genügt nicht, wenn es nur
  zwei Wohnungseigentümer sind; und drei Wohnungseigentümer genügen nicht, wenn sie weniger als ein
  Viertel der Anteile haben.
* **Zwei Wochen Vorlauf (`ladung_zwei_wochen`):** Die Einberufung muss mindestens 14 Tage vor dem Termin
  zur Kenntnis gebracht sein (13 Tage genügen nicht).
* **Kein Stimmrecht in eigener Sache (`kein_stimmrecht_in_eigener_sache`):** Der Betroffene und die ihm
  Nahestehenden stimmen nicht mit. Ob dann ihre Anteile bei der „Mehrheit aller Miteigentumsanteile“ mitzählen, sagt
  das Gesetz nicht (siehe `Beschluss`).
* **Mehrheitseigentümer (`mehrheitseigentuemer_beispiele`):** Wer allein die Mehrheit der Stimmen hat,
  muss sich wegen unverhältnismäßiger Nachteile nach § 30 Abs 2 vor Gericht verantworten, binnen drei
  Monaten ab Erkennbarkeit einer getroffenen Maßnahme.

## Spannungen

* **§ 29 Abs 4, Entschädigung unterhalb der Übermäßigkeit:** Der Wortlaut verlangt kein Übermaß. Zur
  Vorgängernorm § 14 Abs 4 WEG 1975 hielt OGH 5 Ob 93/95 (29. August 1995, ECLI:AT:OGH0002:1995:0050OB00093.95.0829.000)
  am Rande eine finanzielle Abgeltung von Beeinträchtigungen, die hinzunehmen sind, für vorgesehen, aber nur für die in
  § 8 Abs 2 und 3 MRG umschriebenen Eingriffe in das Nutzungsrecht und die daraus folgenden vermögensrechtlichen
  Nachteile; das Rekursgericht hatte Übermaß verlangt. Das Modell folgt dem Wortlaut; welcher Nachteil
  ausgleichbar ist, bleibt Parameter. Eine Entscheidung zu § 29 Abs 4 WEG 2002 wurde nicht gefunden
  (RIS-Volltext- und Rechtssatzsuche, 31. Dezember 2026).

## Nicht modelliert

* Die Wertungen (übermäßige Beeinträchtigung, finanzielle Ausgleichbarkeit, Angemessenheit einer Rücklage
  oder Frist, unverhältnismäßiger Nachteil, wichtiger Grund für die Einberufung) sind Parameter.
* Die Eigentümerversammlung im Übrigen (§ 25 Abs 1 Satz 1 und 2: alle zwei Jahre; Abs 2a: Teilnahme
  elektronisch; Abs 3: Niederschrift und Aufforderung zur Äußerung bei fehlender Mehrheit).
* Die Befugnis zur Vertretung und der Stimmrechtsausschluss nur als Bedingungen, nicht ihre Rechtsfolgen
  für die Berechnung der Mehrheit (§ 24 Abs 2 und 3); ob der Ausschluss nach Abs 3 Anteile aus der
  Gesamtzahl herausnimmt.
* Die Rechtsfolgen eines Beschlusses nach Ablauf der Anfechtungsfrist (Heilung formeller Mängel) und die
  Zuständigkeit des Gerichts und das Verfahren (§ 52 Abs 1).
* Die übrigen Minderheitsrechte in § 30 Abs 1 Z 3, 4, 7 bis 9 im Einzelnen (nur der Katalog, gegen wen
  sich der Antrag richtet), die Frist des § 30 Abs 3 und die Anzeigepflicht (Abs 3).
* § 30 Abs 2 Satz 3: Der Stimmenmehrheit eines einzelnen Wohnungseigentümers ist es gleichzuhalten, wenn
  mehrere durch ein familiäres oder wirtschaftliches Naheverhältnis verbundene Personen zusammen über die
  Mehrheit verfügen. `hatMehrheitAllein` rechnet nur die Anteile eines einzelnen.
* Die Frage, ob ein Antrag bei einem unzuständigen Gericht
  die Frist wahrt. Die Hemmung im Frühjahr 2020 (§ 2 1. COVID-19-JuBG) rechnet `antragsfristEnde`. Der Postlauf wahrt sie nicht: Der Antrag muss innerhalb der Frist bei Gericht einlangen (OGH 5 Ob 183/24h,
  Rz 19); `antragInFrist` nimmt als `heute` diesen Tag.
* Anschläge vor dem 1. Juli 2002 (§ 56 Abs 9: § 13b Abs 4 WEG 1975) und die verfrühte Antragstellung; beides ist `offen`.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 24, 25, 29, 30 WEG 2002, OGH RS0108769, RS0112201, RS0130029, RS0121904, RS0118450, RS0118451 | `monatsfrist_ab_anschlag`, `frist_verlaengert_sich`, `aufhebung_beispiele`, `einberufung_verlangen`, `ladung_zwei_wochen`, `hoechstens_haelfte_nie_mehrheit`, `ruecklage_geht_vor_entschaedigung`, `zwei_fristen_zwei_wege`

namespace AustrianLawLean.WEG.Minderheit

open Frist
open Grundlagen (Datum)
open Grundlagen.Wertung (Wertung)
open Grundlagen.Fristende (Fristkalender Regel Ende argKalender)

/-! ## Fristen (§ 24 Abs 6, § 29 Abs 1, § 30 Abs 2) -/

/-- Das Ende einer Antragsfrist von `n` Monaten ab dem Tag `start`: rechnerisch der entsprechende Tag (sonst der letzte
    Tag des Monats, `Frist.Tag.fristende`); fällt er auf einen Samstag, Sonntag oder anerkannten Feiertag, rückt das Ende
    auf den nächsten Werktag (`Regel.zivilrecht`, § 903 ABGB, Art 5 EuFrÜb). Das ist eine **Anwendung** auf die Fristen
    des WEG: OGH 1 Ob 55/13i (zur Verjährung nach § 1489 ABGB) sagt es für alle materiellrechtlichen Fristen des
    Privatrechts; die Frist des § 24 Abs 6 ist nach OGH 5 Ob 183/24h (18. Dezember 2024, Rz 19, mit RS0106946) eine
    materiell-rechtliche Ausschlussfrist. Nach dem Ausschussbericht 1050 BlgNR 21. GP (gelesen nur in der Wiedergabe in
    Rz 32 dieser Entscheidung) gilt das für die ein-, drei- oder sechsmonatige Anfechtungsfrist, also auch für § 29; für
    § 30 Abs 2 ist es nicht belegt. Eine Entscheidung zum Fristende der §§ 24, 29, 30 WEG an einem freien Tag wurde nicht gefunden
    (RIS-Rechtssätze zur Norm nach Überschriften gesichtet, 24. Dezember 2026). Am Karfreitag ist das Ende bei offener
    Notifikation `offen`. Der Antragstag ist der Tag des Einlangens bei Gericht. -/
def antragsfristEnde (k : Fristkalender) (start : Tag) (n : Nat) : Ende :=
  AustrianLawLean.Grundlagen.HemmungFruehjahr2020.endeMonate .zivilrecht k start (fun d => AustrianLawLean.Grundlagen.Datum.plusMonate d n)

/-- Ist ein Antrag am Tag `heute` in der Frist von `n` Monaten ab `start`? Zwei Fälle bleiben `offen`:
    * Das Ereignis liegt vor dem 1. Juli 2002: Das WEG 2002 galt noch nicht. Für § 24 Abs 6 gilt nach § 56 Abs 9 für früher
      bekannt gemachte Beschlüsse § 13b Abs 4 WEG 1975 weiter (nicht modelliert); für die §§ 29 und 30 sagt § 56 nichts Eigenes.
    * Der Antrag wird vor dem Ereignis eingebracht (vor dem Anschlag, vor der Erkennbarkeit): Ob er als verfrüht abgewiesen
      wird oder wirkt, sagt das Gesetz nicht; eine Entscheidung dazu wurde nicht gefunden (RIS-Volltextsuche, 24. Dezember 2026).
      5 Ob 18/07v betrifft einen anderen Antrag (auf Feststellung der Rechtswirksamkeit vor der Bekanntmachung). -/
def antragInFrist (start heute : Tag) (n : Nat) (k : Fristkalender) : Wertung :=
  if !Tag.hoechstens ⟨2002, 7, 1⟩ start then .offen
  else if start.hoechstens heute then (antragsfristEnde k start n).rechtzeitig (Datum.toTag heute) else .offen

/-- Grenze des Übergangsrechts: Anschlag am 30. Juni 2002 `offen`, am 1. Juli 2002 wird gerechnet (Ende 1. August). -/
example : antragInFrist ⟨2002, 6, 30⟩ ⟨2002, 7, 15⟩ 1 argKalender = .offen ∧
    antragInFrist ⟨2002, 7, 1⟩ ⟨2002, 8, 1⟩ 1 argKalender = .ja ∧
    antragInFrist ⟨2002, 7, 1⟩ ⟨2002, 8, 2⟩ 1 argKalender = .nein := by decide +kernel

/-- § 24 Abs 6 Satz 1: „innerhalb eines Monats ab Anschlag“. -/
def fristMonateP24 : Nat := 1

/-- § 24 Abs 6: Ein Monat ab dem Anschlag des Beschlusses im Haus. `heute` ist der Tag des Antrags. -/
def anfechtungInFrist (anschlag heute : Tag) (k : Fristkalender := argKalender) : Wertung :=
  antragInFrist anschlag heute fristMonateP24 k

/-- Ob die Anfechtung an die Monatsfrist gebunden ist. Nach OGH RS0118450 verlangt ein Beschluss, der den Anschein eines
    Mehrheitsbeschlusses hat, eine fristgerechte Anfechtung; ohne diesen Anschein (etwa: Die Minderheit beschließt unter Ausschluss
    der Mehrheit) ist er unheilbar nichtig. Im Zweifel gilt nach RS0118451 die befristete Anfechtbarkeit, daher zählt `offen` wie
    `ja`. `anschein` sagt, ob der Anschein besteht. -/
def befristetAnfechtbar (anschein : Wertung) : Bool := anschein != .nein

/-- Wie ein Wohnungseigentümer beim Beschluss gestimmt hat. -/
inductive Stimme where
  | dafuer
  | dagegen
  /-- Nicht abgestimmt oder Stimme unbekannt. -/
  | keine
  deriving DecidableEq, Repr

/-- § 29 Abs 1 Satz 1: Den Antrag auf Aufhebung kann „jeder der Überstimmten“ stellen. Wer zugestimmt hat, ist nicht
    überstimmt, wer dagegen gestimmt hat, ist es. Ob auch zählt, wer nicht abgestimmt hat, sagt der Text nicht (`offen`). -/
def antragsberechtigtP29 : Stimme → Wertung
  | .dafuer => .nein
  | .dagegen => .ja
  | .keine => .offen

/-- § 29 Abs 1 Satz 2: Die Frist für den Antrag gegen einen Beschluss der außerordentlichen Verwaltung
    beträgt drei Monate, bei unterbliebener Verständigung von der beabsichtigten Beschlussfassung und
    ihrem Gegenstand (§ 25 Abs 2) sechs Monate. -/
def fristMonateP29 (verstaendigt : Bool) : Nat := if verstaendigt then 3 else 6

/-- § 29 Abs 1: Ist der Antrag auf Aufhebung des Mehrheitsbeschlusses in der Frist (drei oder sechs Monate, mit
    Verschiebung über freie Tage)? -/
def aufhebungsantragRechtzeitig (verstaendigt : Bool) (anschlag heute : Tag) (k : Fristkalender := argKalender) : Wertung :=
  antragInFrist anschlag heute (fristMonateP29 verstaendigt) k

/-- § 30 Abs 2 Satz 1: Drei Monate ab Erkennbarkeit der getroffenen oder aufgetragenen Maßnahme. -/
def antragGegenMehrheitseigentuemerInFrist (erkennbar heute : Tag) (k : Fristkalender := argKalender) : Wertung :=
  antragInFrist erkennbar heute 3 k

/-- Wer spätestens am rechnerischen Tag beantragt, ist in jedem Kalender in der Frist (Ereignis ab dem 1. Juli 2002, Antrag nicht
    davor): Die Verschiebung über freie Tage verlängert sie nur. -/
theorem antrag_bis_rechnerisch_rechtzeitig (start heute : Tag) (n : Nat) (k : Fristkalender)
    (h2002 : Tag.hoechstens ⟨2002, 7, 1⟩ start = true) (hv : start.hoechstens heute = true) (h : Datum.toTag heute ≤ Datum.toTag (start.fristende n)) :
    antragInFrist start heute n k = .ja := by
  simp only [antragInFrist, h2002, hv, Bool.not_true, Bool.false_eq_true, ite_true, ite_false, antragsfristEnde]
  exact Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Grundlagen.HemmungFruehjahr2020.le_endeMonate_frueh _ _ _ _ _ h)

/-- Anwendung: Anschlag am 15. März 2027, Antrag am 9. April. -/
example : anfechtungInFrist ⟨2027, 3, 15⟩ ⟨2027, 4, 9⟩ = .ja :=
  antrag_bis_rechnerisch_rechtzeitig _ _ _ _ (by decide) (by decide) (by decide +kernel)

/-- Anschlag am 31. Jänner 2027: Das rechnerische Ende 28. Februar ist ein Sonntag, ein Antrag am Montag, 1. März ist
    noch in der Frist, am 2. März nicht mehr. Anschlag am 15. März: 15. April (Donnerstag) ist noch in der Frist,
    16. April nicht. -/
theorem monatsfrist_ab_anschlag :
    anfechtungInFrist ⟨2027, 1, 31⟩ ⟨2027, 2, 28⟩ = .ja ∧
    anfechtungInFrist ⟨2027, 1, 31⟩ ⟨2027, 3, 1⟩ = .ja ∧
    anfechtungInFrist ⟨2027, 1, 31⟩ ⟨2027, 3, 2⟩ = .nein ∧
    anfechtungInFrist ⟨2027, 3, 15⟩ ⟨2027, 4, 15⟩ = .ja ∧
    anfechtungInFrist ⟨2027, 3, 15⟩ ⟨2027, 4, 16⟩ = .nein ∧
    anfechtungInFrist ⟨2027, 3, 15⟩ ⟨2027, 3, 14⟩ = .offen := by decide +kernel

/-- **Karfreitag:** Anschlag am 26. Februar 2027, rechnerisches Ende Karfreitag, 26. März. Bis dahin ist der Antrag in der
    Frist; am Dienstag nach Ostern, 30. März, ist es `offen`, solange die Notifikation des Karfreitags nicht geklärt ist; am
    31. März ist er zu spät. -/
theorem monatsfrist_karfreitag :
    anfechtungInFrist ⟨2027, 2, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧
    anfechtungInFrist ⟨2027, 2, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧
    anfechtungInFrist ⟨2027, 2, 26⟩ ⟨2027, 3, 31⟩ = .nein := by decide +kernel

/-- Der Anschlag am 15. März 2027: Am 20. April ist die Monatsfrist des § 24 Abs 6 abgelaufen, die
    Dreimonatsfrist des § 29 Abs 1 läuft noch. -/
theorem zwei_fristen_zwei_wege :
    anfechtungInFrist ⟨2027, 3, 15⟩ ⟨2027, 4, 20⟩ = .nein ∧
    aufhebungsantragRechtzeitig true ⟨2027, 3, 15⟩ ⟨2027, 4, 20⟩ = .ja := by decide +kernel

/-- Wer von der Beschlussfassung nicht verständigt wurde, hat doppelt so lang: Anschlag am 1. März 2027,
    Antrag am 2. August 2027 nur mit unterbliebener Verständigung in der Frist. Die sechs Monate enden am
    Mittwoch, 1. September; am 2. September ist der Antrag zu spät. -/
theorem frist_verlaengert_sich :
    aufhebungsantragRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 8, 2⟩ = .nein ∧
    aufhebungsantragRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 8, 2⟩ = .ja ∧
    aufhebungsantragRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 9, 1⟩ = .ja ∧
    aufhebungsantragRechtzeitig false ⟨2027, 3, 1⟩ ⟨2027, 9, 2⟩ = .nein ∧
    aufhebungsantragRechtzeitig true ⟨2027, 3, 1⟩ ⟨2027, 6, 1⟩ = .ja := by decide +kernel

/-- **Drei und sechs Monate, Ende an freien Tagen:** Ereignis am 31. Juli 2027; das rechnerische Ende 31. Oktober ist ein
    Sonntag, der 1. November Allerheiligen, die Frist läuft bis Dienstag, 2. November (§§ 29 Abs 1 und 30 Abs 2). Sechs Monate ab
    31. Jänner 2027 enden am Samstag, 31. Juli, also am Montag, 2. August. -/
theorem lange_fristen_ueber_freie_tage :
    aufhebungsantragRechtzeitig true ⟨2027, 7, 31⟩ ⟨2027, 11, 2⟩ = .ja ∧
    aufhebungsantragRechtzeitig true ⟨2027, 7, 31⟩ ⟨2027, 11, 3⟩ = .nein ∧
    antragGegenMehrheitseigentuemerInFrist ⟨2027, 7, 31⟩ ⟨2027, 11, 2⟩ = .ja ∧
    antragGegenMehrheitseigentuemerInFrist ⟨2027, 7, 31⟩ ⟨2027, 11, 3⟩ = .nein ∧
    antragGegenMehrheitseigentuemerInFrist ⟨2027, 7, 31⟩ ⟨2027, 7, 30⟩ = .offen ∧
    aufhebungsantragRechtzeitig false ⟨2027, 1, 31⟩ ⟨2027, 8, 2⟩ = .ja ∧
    aufhebungsantragRechtzeitig false ⟨2027, 1, 31⟩ ⟨2027, 8, 3⟩ = .nein := by decide +kernel

/-- Die Frist für Verständigte endet nie später als die für Nichtverständigte: Wer verständigt in der Frist ist, wäre es
    auch unverständigt (für gültige Tage ab 1600, in jedem Kalender). -/
theorem verstaendigt_hat_nie_mehr_zeit (a h : Tag) (k : Fristkalender) (hg : a.gueltig = true) (h1600 : 1600 ≤ a.jahr)
    (hja : aufhebungsantragRechtzeitig true a h k = .ja) : aufhebungsantragRechtzeitig false a h k = .ja := by
  unfold aufhebungsantragRechtzeitig antragInFrist at hja ⊢
  cases h02 : Tag.hoechstens ⟨2002, 7, 1⟩ a with
  | false => simp [h02] at hja
  | true =>
  simp only [h02, Bool.not_true, Bool.false_eq_true, ite_false] at hja ⊢
  cases hv : a.hoechstens h with
  | false => simp [hv] at hja
  | true =>
    simp only [hv, ite_true] at hja ⊢
    have hle : Datum.toTag h ≤ (antragsfristEnde k a (fristMonateP29 true)).frueh := by
      revert hja
      cases antragsfristEnde k a (fristMonateP29 true) with
      | am t =>
        simp only [Ende.rechtzeitig, Ende.frueh]
        by_cases ht : Datum.toTag h ≤ t
        · intro _; exact ht
        · simp [Wertung.ofBool, ht]
      | offen f s =>
        simp only [Ende.rechtzeitig, Ende.frueh]
        split
        · intro _; assumption
        · split <;> simp
    have hm := Grundlagen.HemmungFruehjahr2020.endeMonate_frueh_mono Regel.zivilrecht k a (fun d => d.plusMonate 3) (fun d => d.plusMonate 6)
      (Grundlagen.Datum.plusMonate_mono_monate a 3 6 hg h1600 (by omega))
      (Grundlagen.Datum.plusMonate_mono_monate ⟨2020, 4, 30⟩ 3 6 (by decide) (by decide) (by omega))
    exact Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh _ _ (Nat.le_trans hle hm)

/-- Anwendung: Anschlag am 15. März 2027, Antrag am 14. Juni. -/
example : aufhebungsantragRechtzeitig false ⟨2027, 3, 15⟩ ⟨2027, 6, 14⟩ = .ja :=
  verstaendigt_hat_nie_mehr_zeit _ _ _ (by decide) (by decide) (by decide +kernel)

/-- Beispiele: Anschein `nein` löst die Frist nicht aus, `ja` und `offen` schon; wer dafür war, darf den Antrag nach § 29 nicht
    stellen. -/
theorem antragsberechtigt_und_anschein :
    befristetAnfechtbar .ja = true ∧ befristetAnfechtbar .offen = true ∧ befristetAnfechtbar .nein = false ∧
    antragsberechtigtP29 .dafuer = .nein ∧ antragsberechtigtP29 .dagegen = .ja ∧ antragsberechtigtP29 .keine = .offen ∧
    fristMonateP24 = 1 := by decide

/-! ## Aufhebung eines Beschlusses der außerordentlichen Verwaltung (§ 29 Abs 2 bis 4) -/

/-- Wie das Gericht über den Antrag auf Aufhebung des Mehrheitsbeschlusses entscheidet. -/
inductive Aufhebung where
  /-- Das Gericht hebt den Beschluss auf (Abs 2). -/
  | aufheben
  /-- Der Beschluss besteht (kein Aufhebungsgrund oder Abs 3). -/
  | bleibt
  /-- Der Beschluss besteht, die Veränderung darf aber nur gegen angemessene Entschädigung des
      Antragstellers vorgenommen werden (Abs 4). -/
  | nurGegenEntschaedigung
  deriving DecidableEq, Repr

/-- Der Sachverhalt, über den das Gericht nach § 29 entscheidet. -/
structure Antrag29 where
  /-- Abs 2 Z 1: Die Veränderung beeinträchtigt den Antragsteller übermäßig. -/
  uebermaessigBeeintraechtigt : Bool := false
  /-- Abs 4: Es gibt eine Beeinträchtigung, die finanziell ausgeglichen werden kann (übermäßig oder nicht). -/
  finanziellAusgleichbar : Bool := false
  /-- Abs 2 Z 2: Die Kosten sind (auch unter Berücksichtigung der in absehbarer Zeit anfallenden
      Erhaltungsarbeiten) aus der Rücklage nicht gedeckt. -/
  nichtAusRuecklageGedeckt : Bool := false
  /-- Abs 3: Der nicht gedeckte Kostenanteil wird von der beschließenden Mehrheit getragen. -/
  mehrheitTraegtRest : Bool := false
  /-- Abs 3: Die Verbesserung gereicht allen Wohnungseigentümern eindeutig zum Vorteil. -/
  eindeutigerVorteil : Bool := false
  deriving DecidableEq, Repr

/-- Die Entscheidung nach § 29 Abs 2 bis 4. Liegt Z 2 vor (Kosten nicht aus der Rücklage gedeckt) und
    greift nicht Abs 3 ein, ist aufzuheben, auch wenn die Beeinträchtigung finanziell ausgleichbar wäre
    (Abs 2: „Z 1 oder Z 2“). Sonst führt eine finanziell ausgleichbare Beeinträchtigung zur Entschädigung
    (Abs 4: kein Wort „übermäßig“), eine übermäßige, nicht ausgleichbare (Z 1) zur Aufhebung. -/
def entscheidung (a : Antrag29) : Aufhebung :=
  if a.nichtAusRuecklageGedeckt && !(a.mehrheitTraegtRest || a.eindeutigerVorteil) then .aufheben
  else if a.finanziellAusgleichbar then .nurGegenEntschaedigung
  else if a.uebermaessigBeeintraechtigt then .aufheben
  else .bleibt

/-- Alle drei Ausgänge sind erreichbar: eine Verbesserung mit zu kleiner Rücklage wird aufgehoben, bleibt
    aber, wenn die Mehrheit den Rest trägt oder der Vorteil eindeutig ist; ein ausgleichbarer
    Nachteil wird nur entschädigt, auch wenn er nicht übermäßig ist. -/
theorem aufhebung_beispiele :
    entscheidung { nichtAusRuecklageGedeckt := true } = .aufheben ∧
    entscheidung { nichtAusRuecklageGedeckt := true, mehrheitTraegtRest := true } = .bleibt ∧
    entscheidung { nichtAusRuecklageGedeckt := true, eindeutigerVorteil := true } = .bleibt ∧
    entscheidung { uebermaessigBeeintraechtigt := true } = .aufheben ∧
    entscheidung { uebermaessigBeeintraechtigt := true, finanziellAusgleichbar := true }
      = .nurGegenEntschaedigung ∧
    entscheidung { finanziellAusgleichbar := true } = .nurGegenEntschaedigung ∧
    entscheidung { finanziellAusgleichbar := true, nichtAusRuecklageGedeckt := true } = .aufheben ∧
    entscheidung { finanziellAusgleichbar := true, nichtAusRuecklageGedeckt := true, eindeutigerVorteil := true }
      = .nurGegenEntschaedigung ∧
    entscheidung {} = .bleibt := by decide

/-- Grenzfall: Ist die Beeinträchtigung ausgleichbar, aber die Rücklage nicht gedeckt (Z 2), hebt das
    Gericht auf; trägt die Mehrheit den Rest (Abs 3), bleibt nur die Entschädigung nach Abs 4. -/
theorem ruecklage_geht_vor_entschaedigung :
    entscheidung { uebermaessigBeeintraechtigt := true, finanziellAusgleichbar := true,
                   nichtAusRuecklageGedeckt := true } = .aufheben ∧
    entscheidung { uebermaessigBeeintraechtigt := true, finanziellAusgleichbar := true,
                   nichtAusRuecklageGedeckt := true, mehrheitTraegtRest := true }
      = .nurGegenEntschaedigung := by decide

/-- Wird der nicht gedeckte Kostenanteil von der Mehrheit getragen, hebt das Gericht den Beschluss nie
    wegen der Kosten auf (Abs 3); ohne übermäßige Beeinträchtigung gibt es also keine Aufhebung (eine
    Entschädigung nach Abs 4 bleibt möglich). -/
theorem mehrheit_traegt_rest_nie_kostengrund (a : Antrag29) (h : a.mehrheitTraegtRest = true)
    (hz : a.uebermaessigBeeintraechtigt = false) : entscheidung a ≠ .aufheben := by
  cases hf : a.finanziellAusgleichbar <;> simp [entscheidung, h, hz, hf]

/-! ## Eigentümerversammlung (§ 25) -/

/-- § 25 Abs 1 Satz 3: Mindestens drei Wohnungseigentümer, die zusammen mindestens ein Viertel der
    Anteile haben, können schriftlich unter Angabe eines wichtigen Grundes die Einberufung verlangen. -/
def einberufungVerlangen (wohnungseigentuemer anteile gesamt : Nat) (schriftlich wichtigerGrund : Bool) :
    Bool :=
  3 ≤ wohnungseigentuemer && gesamt ≤ 4 * anteile && schriftlich && wichtigerGrund

/-- Drei Wohnungseigentümer mit 25 von 100 Anteilen: ja; zwei mit 60 Anteilen: nein; drei mit 24
    Anteilen: nein; ohne Schriftform oder wichtigen Grund: nein. -/
theorem einberufung_verlangen :
    einberufungVerlangen 3 25 100 true true = true ∧
    einberufungVerlangen 2 60 100 true true = false ∧
    einberufungVerlangen 3 24 100 true true = false ∧
    einberufungVerlangen 3 25 100 false true = false ∧
    einberufungVerlangen 3 25 100 true false = false := by decide

/-- § 25 Abs 2: Die Einberufung samt den Gegenständen der Beschlussfassung ist mindestens zwei Wochen
    (14 Tage) vor dem Versammlungstermin zur Kenntnis zu bringen. -/
def ladungRechtzeitig (kenntnis versammlung : Tag) (mitGegenstaenden : Bool) : Bool :=
  kenntnis.mindestensTageVor versammlung 14 && mitGegenstaenden

/-- 14 Tage genügen, 13 nicht; ohne Gegenstände genügt auch das nicht. -/
theorem ladung_zwei_wochen :
    ladungRechtzeitig ⟨2027, 5, 1⟩ ⟨2027, 5, 15⟩ true = true ∧
    ladungRechtzeitig ⟨2027, 5, 2⟩ ⟨2027, 5, 15⟩ true = false ∧
    ladungRechtzeitig ⟨2027, 5, 1⟩ ⟨2027, 5, 15⟩ false = false := by decide

/-! ## Stimmrecht und Vertretung (§ 24 Abs 2, 3) -/

/-- § 24 Abs 3: Betrifft der Gegenstand der Beschlussfassung ein Rechtsgeschäft, Rechtsverhältnis oder
    einen Rechtsstreit mit dem Wohnungseigentümer selbst oder einer Person mit familiärem oder
    wirtschaftlichem Naheverhältnis zu ihm, hat er kein Stimmrecht. -/
def stimmberechtigt (betroffenSelbst betroffenNahestehender : Bool) : Bool :=
  !(betroffenSelbst || betroffenNahestehender)

/-- In eigener Sache und bei Naheverhältnis nie, sonst immer. -/
theorem kein_stimmrecht_in_eigener_sache :
    stimmberechtigt true false = false ∧ stimmberechtigt false true = false ∧
    stimmberechtigt false false = true := by decide

/-- § 24 Abs 2 Satz 2: Wer für einen Wohnungseigentümer einschreitet, braucht eine schriftliche
    Vollmacht, die höchstens drei Jahre (36 Monate) alt ist, oder eine Vorsorgevollmacht oder
    Erwachsenenvertretung; sonst ist das Handeln nur wirksam, wenn der Wohnungseigentümer es nachträglich
    binnen 14 Tagen schriftlich genehmigt. -/
def vertretungWirksam (schriftlicheVollmacht : Bool) (vollmachtAlterMonate : Nat)
    (vorsorgeOderErwachsenenvertretung nachtraeglichBinnen14TagenGenehmigt : Bool) : Bool :=
  (schriftlicheVollmacht && vollmachtAlterMonate ≤ 36) || vorsorgeOderErwachsenenvertretung ||
    nachtraeglichBinnen14TagenGenehmigt

/-- Eine drei Jahre alte Vollmacht genügt, eine vier Jahre alte nur mit nachträglicher Genehmigung. -/
theorem vollmacht_drei_jahre :
    vertretungWirksam true 36 false false = true ∧ vertretungWirksam true 48 false false = false ∧
    vertretungWirksam true 48 false true = true ∧ vertretungWirksam false 0 false false = false := by
  decide

/-! ## Minderheitsrechte (§ 30) -/

/-- Die Anträge des § 30 Abs 1 (Auswahl nach Ziffern). -/
inductive Antrag30 where
  /-- Z 1: Arbeiten der ordentlichen Erhaltung binnen angemessener Frist durchführen. -/
  | erhaltungsarbeiten
  /-- Z 2: Rücklage bilden, erhöhen oder mindern. -/
  | ruecklage
  /-- Z 3: Ratenzahlung bei Erhaltungsarbeiten. -/
  | raten
  /-- Z 4: Feuer- und Haftpflichtversicherung. -/
  | versicherung
  /-- Z 5: Dem Verwalter die Einhaltung der Pflichten aus § 20 Abs 2 bis 7 auftragen oder den
      Verwaltungsvertrag auflösen. -/
  | verwalterPflichten
  /-- Z 6: Einen Verwalter oder vorläufigen Verwalter bestellen. -/
  | verwalterBestellen
  /-- Z 7: Bestimmungen der Hausordnung aufheben oder ändern. -/
  | hausordnung
  /-- Z 8: Unwirksamkeit von Bestimmungen der Gemeinschaftsordnung feststellen, die § 26 widersprechen. -/
  | gemeinschaftsordnung
  /-- Z 9: Die Kündigung eines Stellplatz-Mietvertrags wegen eigenen Bedarfs (nur Eigentümer einer
      Wohnung oder sonstigen selbständigen Räumlichkeit). -/
  | stellplatzKuendigung
  deriving DecidableEq, Repr

/-- Gegen wen sich der Antrag richtet. -/
inductive Gegner where
  | uebrigeWohnungseigentuemer
  | verwalter
  deriving DecidableEq, Repr

/-- § 30 Abs 1: Der Antrag richtet sich gegen die übrigen Wohnungseigentümer, im Fall der Z 5 aber gegen
    den Verwalter. -/
def gegner : Antrag30 → Gegner
  | .verwalterPflichten => .verwalter
  | _ => .uebrigeWohnungseigentuemer

/-- § 30 Abs 1 Z 9: Nur ein Wohnungseigentümer einer Wohnung oder sonstigen selbständigen
    Räumlichkeit kann diesen Antrag stellen; sonst kann jeder Wohnungseigentümer jeden Antrag stellen. -/
def darfBeantragen (a : Antrag30) (eigentuemerWohnungOderRaeumlichkeit : Bool) : Bool :=
  match a with
  | .stellplatzKuendigung => eigentuemerWohnungOderRaeumlichkeit
  | _ => true

/-- Der Antrag gegen den Verwalter und der gegen die Übrigen, der Stellplatz-Antrag nicht für den bloßen
    Stellplatzeigentümer. -/
theorem minderheitsrechte_beispiele :
    gegner .verwalterPflichten = .verwalter ∧ gegner .ruecklage = .uebrigeWohnungseigentuemer ∧
    darfBeantragen .ruecklage false = true ∧ darfBeantragen .stellplatzKuendigung false = false ∧
    darfBeantragen .stellplatzKuendigung true = true := by decide

/-- § 30 Abs 2: Ein Wohnungseigentümer hat die Mehrheit der Stimmen, wenn er allein einen Beschluss nach
    § 24 Abs 4 fassen könnte, auch wenn alle anderen dagegen stimmen (`anteile` von `gesamt`). -/
def hatMehrheitAllein (gesamt anteile : Nat) : Bool :=
  Beschluss.beschlossen gesamt anteile (gesamt - anteile)

/-- Mit 51 von 100 Anteilen allein, mit 50 nicht; mit 34 nicht, weil die übrigen 66 dagegen die
    zwei Drittel der abgegebenen Stimmen verhindern. Die Maßnahme am 5. April, erkennbar am 5. April:
    Antrag am 5. Juli noch in der Frist, am 6. Juli nicht. -/
theorem mehrheitseigentuemer_beispiele :
    hatMehrheitAllein 100 51 = true ∧ hatMehrheitAllein 100 50 = false ∧
    hatMehrheitAllein 100 34 = false ∧
    antragGegenMehrheitseigentuemerInFrist ⟨2027, 4, 5⟩ ⟨2027, 7, 5⟩ = .ja ∧
    antragGegenMehrheitseigentuemerInFrist ⟨2027, 4, 5⟩ ⟨2027, 7, 6⟩ = .nein := by decide +kernel

/-- Ein Wohnungseigentümer mit höchstens der Hälfte der Anteile ist nie Mehrheitseigentümer (wenn es
    überhaupt Anteile gibt). -/
theorem hoechstens_haelfte_nie_mehrheit (g a : Nat) (hg : 0 < g) (h : 2 * a ≤ g) : hatMehrheitAllein g a = false := by
  simp [hatMehrheitAllein, Beschluss.beschlossen, Beschluss.mehrheitAller, Beschluss.zweiDrittel]
  omega

/-- Frühjahr 2020: Anschlag am 2. März, der Monat endet mit den 40 Tagen am 12. Mai. -/
example :
    anfechtungInFrist ⟨2020, 3, 2⟩ ⟨2020, 5, 12⟩ = .ja ∧ anfechtungInFrist ⟨2020, 3, 2⟩ ⟨2020, 5, 13⟩ = .nein := by decide +kernel

end AustrianLawLean.WEG.Minderheit
