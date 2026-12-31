import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Freiwilliges Sozialjahr: Teilnahme, Vereinbarung, Freistellung und Freizeit (§§ 6, 7, 7a, 12 bis 14, 17 FreiwG)

Freiwilligengesetz (FreiwG), BGBl. I Nr. 17/2012, Gesetzesnummer 20007753. Fassung: RIS, geltende Fassung am
11. Dezember 2026, CC BY 4.0. § 6 (`NOR40254762`), § 7 (`NOR40254763`), § 12 (`NOR40254768`), § 13 (`NOR40254769`),
§ 14 (`NOR40254770`), § 17 (`NOR40254772`), § 24 (`NOR40254777`), alle ab 1. 9. 2023 (§ 46 Abs 16, `NOR40280200`).
Seit 1. Jänner 2027 (BGBl. I Nr. 126/2026, § 46 Abs 19, `NOR40282482`): § 7 (`NOR40282475`, bis zu 40 Wochenstunden in begründeten
Ausnahmefällen) und § 7a (`NOR40282536`, Variante Ehrenamt). Historisch: § 7 in der Fassung vom 31. August 2023 (`NOR40235896`); § 13 Abs 1 lautete damals gleich
(`NOR40137444`, nur „Der/die Teilnehmer/in“ statt „Der Teilnehmer bzw. die Teilnehmerin“).

Zitate:
* **§ 6 Satz 1 FreiwG:** „Das Freiwillige Sozialjahr gehört zu den besonderen Formen des freiwilligen Engagements,
  ist im Interesse des Gemeinwohls und kann nicht im Rahmen eines Arbeitsverhältnisses absolviert werden.“
* **§ 7 FreiwG:** „Die Teilnehmenden des Freiwilligen Sozialjahres sind Personen ohne einschlägige abgeschlossene
  Berufsausbildung nach Vollendung des 17. Lebensjahres – bei besonderer Eignung auch bereits vor Vollendung des 17.
  Lebensjahres – die einmalig eine freiwillige praktische Hilfstätigkeit in der Dauer von sechs bis zwölf Monaten
  bei einer von einem anerkannten Träger (§ 8) zugewiesenen Einsatzstelle im Inland gemäß § 9 zur Erreichung der in
  § 6 genannten Ziele ausüben (Ausbildungsverhältnis). […] Der Teilnehmer bzw. die Teilnehmerin darf nicht mehr als
  34 Wochenstunden tätig sein. Die Teilnehmenden des Freiwilligen Sozialjahres dürfen keiner Einsatzstelle
  zugewiesen werden, bei der sie im Zeitpunkt des Einsatzes erwerbstätig sind oder eine Erwerbstätigkeit vor weniger
  als einem Jahr vor Abschluss der Einsatzvereinbarung beendet haben.“
* **§ 7 FreiwG ab 1. Jänner 2027** (`NOR40282475`), neu nach den 34 Wochenstunden: „In begründeten Ausnahmefällen darf der Teilnehmer bzw.
  die Teilnehmerin bis zu 40 Wochenstunden tätig sein.“
* **§ 7a FreiwG ab 1. Jänner 2027:** „Auf einen 2000 Stunden umfassenden Dienst im Sinne des § 12c Abs. 1 Zivildienstgesetz 1986 (ZDG),
  BGBl. Nr. 679/1986 in der jeweils geltenden Fassung, können ehrenamtliche Ersatzleistungen im Ausmaß von höchstens 400 Stunden
  angerechnet werden (Variante Ehrenamt). Um die Variante in Anspruch zu nehmen, schließen die Teilnehmenden bis zum Beginn des sechsten
  Monats des Freiwilligen Sozialjahres eine Vereinbarung mit dem anerkannten Träger des Freiwilligen Sozialjahres über eine ehrenamtliche
  Ersatzleistung im Ausmaß von maximal 400 Stunden. Die ehrenamtliche Ersatzleistung ist beim selben Träger wie das Freiwillige Sozialjahr
  zu erbringen.“ und „Der Teilnehmende hat der Zivildienstserviceagentur die Erbringung der ehrenamtlichen Ersatzleistung im Umfang von bis
  zu 400 Stunden binnen fünf Jahren nach Ende des Freiwilligen Sozialjahres anhand einer vom Träger ausgestellten Bescheinigung
  nachzuweisen. Für die Dauer der ehrenamtlichen Ersatzleistung ruhen sämtliche Ansprüche und Leistungen aufgrund des Freiwilligengesetzes.“
* **§ 7 FreiwG in der Fassung vom 31. August 2023** (historisch, `NOR40235896`): „Die Teilnehmer/innen des
  Freiwilligen Sozialjahres sind Personen ohne einschlägige abgeschlossene Berufsausbildung nach Vollendung des 17.
  Lebensjahres – bei besonderer Eignung nach Vollendung des 16. Lebensjahres – die einmalig eine freiwillige
  praktische Hilfstätigkeit in der Dauer von sechs bis zwölf Monaten […] ausüben“; der letzte Satz über die
  Erwerbstätigkeit fehlte.
* **§ 12 Abs 1 FreiwG:** „Der nach § 8 anerkannte Träger und der Teilnehmer bzw. die Teilnehmerin am Freiwilligen
  Sozialjahr schließen vor Beginn des Einsatzes eine schriftliche Vereinbarung ab. Sie muss enthalten: 1. Vor- und
  Familienname, Geburtsdatum und Anschrift des Teilnehmers bzw. der Teilnehmerin, 2. die Bezeichnung des Trägers des
  Freiwilligen Sozialjahres und der Einsatzstelle, 3. die Dauer des Freiwilligen Sozialjahres sowie Regelungen für den
  Fall der vorzeitigen Beendigung des Einsatzes, wobei die Rückerstattung von Ausbildungskosten nicht vereinbart
  werden darf, 4. die beiderseitige Erklärung, dass die Bestimmungen dieses Gesetzes während der Durchführung des
  Freiwilligen Sozialjahres einzuhalten sind, 5. die Angabe des Anerkennungsbescheides des Trägers, 6. Angaben zur Art
  und Höhe von allfälligen Geld- oder Sachleistungen für Unterkunft, Verpflegung, Arbeitskleidung sowie des
  Taschengeldes, 7. die Angabe des Ausmaßes der Freistellung und 8. die Ziele des Einsatzes und die wesentlichen der
  Zielerreichung dienenden Maßnahmen, 9. die Information des Teilnehmers bzw. der Teilnehmerin, dass die Daten der
  Vereinbarung […] übermittelt werden.“
* **§ 13 Abs 1 FreiwG:** „Der Teilnehmer bzw. die Teilnehmerin hat für das Freiwillige Sozialjahr einen Anspruch auf
  Freistellung im Ausmaß von 25 Tagen. Bei einer kürzeren Dauer des Freiwilligen Sozialjahres von weniger als zwölf
  Monaten gebührt Freistellung in dem Ausmaß, das dem um die Dauer des verkürzten Freiwilligen Sozialjahres
  entspricht. Ergeben sich bei der Berechnung des Freistellungsausmaßes Teile von Tagen, so sind diese auf ganze Tage
  aufzurunden.“
* **§ 13 Abs 2 Satz 3 FreiwG:** „Während der Freistellung behält der Teilnehmer bzw. die Teilnehmerin den Anspruch auf
  das gemäß § 12 gebührende Taschengeld.“
* **§ 14 FreiwG:** „Der Rechtsträger der Einsatzstelle hat Teilnehmenden, die nicht dem Kinder- und
  Jugendlichen-Beschäftigungsgesetz 1987, BGBl. Nr. 599/1987, unterliegen, in jeder Kalenderwoche eine
  ununterbrochene Freizeit von mindestens 36 Stunden zu gewähren.“
* **§ 17 Abs 2 FreiwG:** „Die Verletzung der den Rechtsträgern der Einsatzstelle in § 14 und § 15 auferlegten Pflichten
  bildet eine Verwaltungsübertretung, die von der Bezirksverwaltungsbehörde 1. bei Übertretungen des § 14 mit einer
  Geldstrafe von bis zu 1 090 €, 2. bei Übertretung des § 15 nach den Strafbestimmungen des MSchG zu bestrafen ist,
  sofern die Tat nicht nach anderen Vorschriften einer strengeren Strafe unterliegt.“
* **§ 3 KJBG 1987** (`NOR12113234`, Wortlaut aus `KJBG.Altersgrenzen`): „Jugendliche im Sinne dieses Bundesgesetzes sind
  Personen bis zur Vollendung des 18. Lebensjahres, die nicht als Kinder im Sinne des § 2 Abs. 1 gelten.“
* **§ 24 FreiwG:** „Die Regelungen des Abschnittes 2 gelten für das Freiwillige Umweltschutzjahr sinngemäß mit
  folgenden Abweichungen: […]“ (die Abweichungen betreffen Behörde, Verzeichnis, Einsatzbereiche, Berichte, Daten und
  Förderung, nicht die hier modellierten Regeln). § 27 FreiwG ordnet dasselbe für Abschnitt 4 an.

## Lesarten

* **Alter:** in vollendeten Lebensjahren am Tag des Beginns des Einsatzes; welcher Tag maßgeblich ist, sagt § 7 nicht
  (**Lesart**). Unter 17 Jahren entscheidet die Wertung „besondere Eignung“ (`Bewerbung.besondereEignung`).
* **Dauer:** in ganzen Monaten; „sechs bis zwölf Monaten“ schließt beide Grenzen ein.
* **Wochenstunden:** in Minuten, damit „nicht mehr als 34 Wochenstunden“ auf die Minute geprüft wird. Ab 2027 sind mehr als 34 und bis zu 40
  Stunden nur in einem begründeten Ausnahmefall erlaubt (Wertung). Die Grenze
  ist eine Grenze für den Einsatz, keine Voraussetzung der Teilnahme: `wochenzeitZulaessig` geht nicht in
  `Bewerbung.teilnahme` ein.
* **Ein Jahr seit dem Ende der Erwerbstätigkeit:** Endete sie am Tag `e`, ist die Zuweisung jedenfalls gesperrt, wenn die
  Einsatzvereinbarung vor dem Jahrestag von `e` geschlossen wird (`Grundlagen.Datum.plusJahre`), und jedenfalls frei
  danach. Am Jahrestag selbst gehen zwei Lesarten auseinander: Zählt man wie bei Dauerzuständen den Tag `e` mit (**Analogie**
  zu VwGH 95/08/0240, der so das Lebensalter zählt, wiedergegeben in `Grundlagen.Lebensalter`; zur Erwerbssperre gibt
  es keine Entscheidung), ist am Jahrestag ein Jahr vergangen (`erwerbssperre`); zählt
  man nach § 902 Abs 2 ABGB den Tag `e` nicht mit, endet das Jahr erst mit Ablauf des Jahrestags (`erwerbssperre902`).
  Das Modell entscheidet das nicht: Am Jahrestag ist die Sperre `offen` (`keineSperreW`, `erwerbssperre_lesarten`).
  Keine Rechtsprechung gefunden. Die Materialien nennen nur den Zweck (ErläutRV 2085 BlgNR 27. GP, zu § 7: „Sinn der
  Ergänzung des § 7 ist, einer Umgehung eines entgeltlichen Dienstverhältnisses“ … „unter dem Deckmantel der
  ehrenamtlichen Tätigkeit entgegenzuwirken“).
* **Freistellung bei kürzerer Dauer:** Satz 2 des § 13 Abs 1 ist im Wortlaut verstümmelt („in dem Ausmaß, das dem um
  die Dauer des verkürzten Freiwilligen Sozialjahres entspricht“). Das Modell liest ihn als anteilige Kürzung: 25 Tage
  mal Monate durch zwölf, auf ganze Tage aufgerundet (Satz 3). Die Anteilsrechnung ist **Lesart**; dass Teile von
  Tagen aufzurunden sind, steht im Wortlaut. Die Materialien stützen die Anteilsrechnung: „Bei einer Dauer des
  Freiwilligen Sozialjahres von weniger als 12 Monaten besteht ein aliquoter Anspruch.“ (ErläutRV 1634 BlgNR 24. GP, zu
  § 13). Sie sprechen dort von „25 Arbeitstagen“, der Wortlaut von „25 Tagen“; das Modell zählt Tage ohne Unterscheidung.
* **KJBG:** Ab Vollendung des 18. Lebensjahres ist niemand Jugendlicher nach § 3 KJBG; dann steht fest, dass § 14
  gilt. Darunter ist es eine Wertung, ob der Teilnehmende dem KJBG unterliegt (`verstoss14`).
* **„Einschlägig“** ist eine Wertung (`Bewerbung.ausbildungEinschlaegig`); dass eine Berufsausbildung abgeschlossen ist,
  eine Tatsache.
* **„Einmalig“:** Das Modell liest es so, dass noch kein Freiwilliges Sozialjahr absolviert sein darf (`Bewerbung.schonTeilgenommen`).

## Rechtsprechung

Abgefragt: `ris.py judikatur "FreiwG"` bei Justiz und VwGH (je 0 Treffer), `"FreiwG §6"`, `"FreiwG §7"` und
`"FreiwG §12"` beim BVwG (2, 1 und 1 Treffer; Volltexte gelesen). Zu §§ 7, 13 und 14 hat keine gelesene Entscheidung
etwas entschieden, was über den Wortlaut hinausgeht: BVwG W227 2259454-1 (19. 4. 2024,
`ECLI:AT:BVWG:2024:W227.2259454.1.00`) zitiert § 7 in der alten Fassung und entscheidet nur, dass ein Ehrenamt keine
Tätigkeit nach § 1 Abs 2 Z 2 ist (siehe `FreiwG.Dienste`); BVwG W208 2249200-1 (siehe `ZDG.Freiwilligendienst`) betrifft
die Unterschrift unter der Vereinbarung nach § 12.

## Befunde

* **Seit 1. 9. 2023 keine feste Untergrenze mehr unter 17 Jahren (`alter_novelle_2023`,
  `vorher_nachher_fuenfzehn`).** Bis 31. 8. 2023 konnte bei besonderer Eignung frühestens mit 16 teilnehmen, wer
  noch nicht 17 war; die geltende Fassung sagt „auch bereits vor Vollendung des 17. Lebensjahres“ ohne Untergrenze.
  Ab 16 Jahren rechnen beide Fassungen gleich; mit 15 Jahren und besonderer Eignung war die Teilnahme früher
  nach § 7 ausgeschlossen und ist es nach § 7 heute nicht (Schulpflicht und Ausbildungspflicht sind nicht geprüft).
* **Feststehendes schlägt die Wertung (`tatsache_fehlt_dann_nein`, `sperre_dann_nein`, `erwerbstaetig_sperrt`).** Ist die Dauer außerhalb von sechs bis zwölf
  Monaten, liegt die Einsatzstelle nicht im Inland, wurde schon ein Sozialjahr absolviert oder greift die Sperre
  wegen Erwerbstätigkeit, ist die Teilnahme ausgeschlossen, auch wenn Eignung und Einschlägigkeit offen sind.
* **Freistellung 13 bis 25 Tage (`freistellung_tabelle`, `freistellung_aufgerundet`, `freistellung_monoton`).** Im
  Modell sind es bei sechs Monaten 13 Tage (12,5 aufgerundet) und je Monat zwei Tage mehr
  (13, 15, 17, 19, 21, 23, 25); die Aufrundung ist für jede Dauer unter zwölf Monaten exakt (nie mehr als ein Tag zu viel).
* **Sperre der früheren Arbeitsstelle ein Jahr (`erwerbssperre_lesarten`).** Wer bei der Einsatzstelle am
  1. 9. 2025 zu arbeiten aufgehört hat, kann ihr mit einer am 31. 8. 2026 geschlossenen Vereinbarung nicht zugewiesen
  werden, mit einer am 2. 9. 2026 geschlossenen schon; für den 1. 9. 2026 hängt es an der Zählung (siehe Lesarten).

## Nicht modelliert

* Die Ziele (§ 6 Satz 2), Lernziele und pädagogische Begleitung (§ 7 Satz 2), die Rücksicht auf das Verhältnis zu
  hauptberuflichen Kräften (§ 7 letzter Satz), die Informationspflichten (§ 10), die Qualitätssicherung (§ 11), das
  Zertifikat (§ 12 Abs 2, siehe aber `ZDG.Freiwilligendienst`), die Änderung von Vereinbarungen bei Notständen (§ 12
  Abs 3), der Verbrauch der Freistellung (§ 13 Abs 2) und die Sonderfreistellung aus wichtigen persönlichen Gründen
  (§ 13 Abs 3, Ermessen), Mutterschutz (§ 15), Haftung (§ 16), Gleichbehandlung (§ 18), Daten (§ 19), Zuständigkeit
  der Arbeits- und Sozialgerichte (§ 20).
* Ob ein Teilnehmender unter 18 Jahren dem KJBG unterliegt (eine Wertung, Parameter von `verstoss14`), und die
  Ruhezeiten nach dem KJBG selbst.
* Dass die Einsatzstelle „von einem anerkannten Träger (§ 8) zugewiesen“ sein muss (§ 7 Satz 1): Das Modell nimmt es an
  (zur Anerkennung siehe `FreiwG.Traeger`).
* Die Strafe für Verstöße gegen § 15 (nach dem MSchG) und die Subsidiarität („sofern die Tat nicht nach anderen
  Vorschriften einer strengeren Strafe unterliegt“).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6, 7, 7a, 12 bis 14, 17 FreiwG | `alter_novelle_2023`, `tatsache_fehlt_dann_nein`, `freistellung_aufgerundet`, `erwerbssperre_lesarten`, `sperre_dann_nein`

namespace AustrianLawLean.FreiwG.Sozialjahr

open Grundlagen Grundlagen.Wertung

/-! ## Teilnahme (§ 7) -/

/-- § 7 Satz 1: Dauer von sechs bis zwölf Monaten (beide Grenzen eingeschlossen). -/
def dauerZulaessig (monate : Nat) : Bool := 6 ≤ monate && monate ≤ 12

/-- Erster Tag der Fassung nach BGBl. I Nr. 126/2026. -/
def abNovelle2027 : Datum := ⟨2027, 1, 1⟩

/-- § 7 Satz 3 und 4: höchstens 34 Wochenstunden, in Minuten (34 · 60 = 2040); ab 1. Jänner 2027 in begründeten Ausnahmefällen
    (`begruendet`) bis 40 Stunden. -/
def wochenzeitZulaessig (stichtag : Datum) (minuten : Nat) (begruendet : Wertung) : Wertung :=
  if minuten ≤ 34 * 60 then .ja
  else if Datum.lt stichtag abNovelle2027 || decide (40 * 60 < minuten) then .nein
  else begruendet

/-- § 7a Satz 2 und 3: Ist die Vereinbarung über die Variante Ehrenamt fristgerecht und im zulässigen Ausmaß? `beginn`: erster Tag des
    Sozialjahres, `abschluss`: Tag der Vereinbarung. Vor dem 1. Jänner 2027 `none`, ebenso im Abschnitt 4 (Auslandsdienste, § 27 Z 11).
    Am Tag, an dem der sechste Monat beginnt, ist offen, ob das noch „bis zum Beginn“ ist. -/
def varianteEhrenamtVereinbarung (beginn abschluss : Datum) (ersatzStunden : Nat) (selberTraeger abschnitt4 : Bool) : Option Wertung :=
  if abschnitt4 || Datum.lt abschluss abNovelle2027 then none
  else
    let sechsterMonat := Datum.plusMonate beginn 5
    some ((Wertung.ofBool (decide (ersatzStunden ≤ 400) && selberTraeger)).und
      (if Datum.lt abschluss sechsterMonat then .ja else if abschluss == sechsterMonat then .offen else .nein))

/-- § 7a Satz 6: Nachweis der Ersatzleistung binnen fünf Jahren nach Ende des Sozialjahres. -/
def varianteEhrenamtNachweisRechtzeitig (ende nachweis : Datum) : Bool := Datum.le nachweis (Datum.plusMonate ende 60)

example :
    varianteEhrenamtVereinbarung ⟨2027, 9, 1⟩ ⟨2028, 1, 31⟩ 400 true false = some .ja ∧
    varianteEhrenamtVereinbarung ⟨2027, 9, 1⟩ ⟨2028, 2, 1⟩ 400 true false = some .offen ∧
    varianteEhrenamtVereinbarung ⟨2027, 9, 1⟩ ⟨2028, 2, 2⟩ 400 true false = some .nein ∧
    varianteEhrenamtVereinbarung ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ 401 true false = some .nein ∧
    varianteEhrenamtVereinbarung ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ 400 false false = some .nein ∧
    varianteEhrenamtVereinbarung ⟨2027, 9, 1⟩ ⟨2027, 9, 1⟩ 400 true true = none ∧
    varianteEhrenamtVereinbarung ⟨2026, 9, 1⟩ ⟨2026, 9, 1⟩ 400 true false = none ∧
    varianteEhrenamtNachweisRechtzeitig ⟨2028, 8, 31⟩ ⟨2033, 8, 31⟩ = true ∧
    varianteEhrenamtNachweisRechtzeitig ⟨2028, 8, 31⟩ ⟨2033, 9, 1⟩ = false := by
  decide +kernel

/-- Was über die Teilnahme am Freiwilligen Sozialjahr entscheidet (§ 7). Tatsachen sind Pflichtfelder, die zwei
    Wertungen haben die Voreinstellung `offen`. -/
structure Bewerbung where
  /-- Vollendete Lebensjahre am Tag des Beginns des Einsatzes (Lesart). -/
  alter : Nat
  /-- Besondere Eignung (nur unter 17 Jahren von Bedeutung; Wertung). -/
  besondereEignung : Wertung := .offen
  /-- Eine Berufsausbildung ist abgeschlossen (Tatsache). -/
  berufsausbildungAbgeschlossen : Bool
  /-- Die abgeschlossene Berufsausbildung ist einschlägig (Wertung). -/
  ausbildungEinschlaegig : Wertung := .offen
  /-- Es wurde schon ein Freiwilliges Sozialjahr absolviert („einmalig“). -/
  schonTeilgenommen : Bool
  /-- Vereinbarte Dauer in ganzen Monaten. -/
  monate : Nat
  /-- Die zugewiesene Einsatzstelle liegt im Inland. -/
  einsatzstelleImInland : Bool
  /-- Im Zeitpunkt des Einsatzes erwerbstätig bei der Einsatzstelle. -/
  erwerbstaetigBeiStelle : Bool
  /-- Letzter Tag einer früheren Erwerbstätigkeit bei der Einsatzstelle, falls es eine gab. -/
  frueheresErwerbsende : Option Datum
  /-- Tag des Abschlusses der Einsatzvereinbarung. -/
  abschluss : Datum
  deriving DecidableEq, Repr

/-- § 7 Satz 1: Alter nach der geltenden Fassung. Ab Vollendung des 17. Lebensjahres `ja`, darunter entscheidet die
    besondere Eignung (keine Untergrenze). -/
def alterW (alter : Nat) (eignung : Wertung) : Wertung :=
  if 17 ≤ alter then .ja else eignung

/-- § 7 Satz 1 in der Fassung vom 31. August 2023 (historisch): ab 17 `ja`, mit 16 entscheidet die besondere Eignung,
    darunter `nein`. -/
def alterWBis2023 (alter : Nat) (eignung : Wertung) : Wertung :=
  if 17 ≤ alter then .ja else if 16 ≤ alter then eignung else .nein

/-- § 7 Satz 1: „ohne einschlägige abgeschlossene Berufsausbildung“. Ohne abgeschlossene Berufsausbildung `ja`, sonst
    die verneinte Wertung „einschlägig“. -/
def ausbildungW (abgeschlossen : Bool) (einschlaegig : Wertung) : Wertung :=
  if abgeschlossen then Wertung.nicht einschlaegig else .ja

/-- § 7 letzter Satz, Zählung mit dem Tag des Endes (Lesart, siehe Dateikopf): Zuweisung gesperrt, wenn der
    Teilnehmende bei der Einsatzstelle erwerbstätig ist oder dort eine Erwerbstätigkeit vor weniger als einem Jahr vor
    Abschluss der Einsatzvereinbarung beendet hat; am Jahrestag des Endes nicht mehr gesperrt. -/
def erwerbssperre (erwerbstaetig : Bool) (ende : Option Datum) (abschluss : Datum) : Bool :=
  erwerbstaetig ||
    match ende with
    | some e => Datum.lt abschluss (Datum.plusJahre e 1)
    | none => false

/-- § 7 letzter Satz, Zählung nach § 902 Abs 2 ABGB (Lesart, siehe Dateikopf): Der Tag des Endes zählt nicht mit, das
    Jahr endet mit Ablauf des Jahrestags; am Jahrestag noch gesperrt. -/
def erwerbssperre902 (erwerbstaetig : Bool) (ende : Option Datum) (abschluss : Datum) : Bool :=
  erwerbstaetig ||
    match ende with
    | some e => Datum.le abschluss (Datum.plusJahre e 1)
    | none => false

/-- § 7 letzter Satz als Wertung „keine Sperre“: Stimmen beide Zählungen überein, steht das Ergebnis fest; sonst (nur
    am Jahrestag) `offen`. -/
def keineSperreW (erwerbstaetig : Bool) (ende : Option Datum) (abschluss : Datum) : Wertung :=
  if erwerbssperre erwerbstaetig ende abschluss == erwerbssperre902 erwerbstaetig ende abschluss then
    Wertung.ofBool !(erwerbssperre erwerbstaetig ende abschluss)
  else .offen

/-- Die Tatsachen des § 7: Dauer, Inland, einmalig (die Erwerbssperre steht in `keineSperreW`). -/
def Bewerbung.tatsachen (b : Bewerbung) : Bool :=
  dauerZulaessig b.monate && b.einsatzstelleImInland && !b.schonTeilgenommen

/-- § 7: Kann die Person nach der geltenden Fassung am Freiwilligen Sozialjahr teilnehmen? Kleene-`und` aus den
    Tatsachen, der Erwerbssperre und den zwei Wertungen; fehlt eine Tatsache, ist das Ergebnis `nein`. -/
def Bewerbung.teilnahme (b : Bewerbung) : Wertung :=
  Wertung.und (Wertung.ofBool b.tatsachen)
    (Wertung.und (keineSperreW b.erwerbstaetigBeiStelle b.frueheresErwerbsende b.abschluss)
      (Wertung.und (alterW b.alter b.besondereEignung)
        (ausbildungW b.berufsausbildungAbgeschlossen b.ausbildungEinschlaegig)))

/-- Musterbewerbung: 18 Jahre, Matura (keine abgeschlossene Berufsausbildung), zehn Monate im Inland, nie bei der
    Einsatzstelle erwerbstätig. -/
def muster : Bewerbung :=
  { alter := 18, berufsausbildungAbgeschlossen := false, schonTeilgenommen := false, monate := 10,
    einsatzstelleImInland := true, erwerbstaetigBeiStelle := false, frueheresErwerbsende := none,
    abschluss := ⟨2026, 8, 1⟩ }

/-- Beispiele: Die Musterbewerbung ist zulässig; mit 16 Jahren offen (Eignung nicht entschieden), mit entschiedener
    Eignung `ja`; mit 13 Monaten `nein`; mit abgeschlossener Berufsausbildung offen, bis die Einschlägigkeit
    entschieden ist. -/
example :
    muster.teilnahme = .ja ∧
    { muster with alter := 16 }.teilnahme = .offen ∧
    { muster with alter := 16, besondereEignung := .ja }.teilnahme = .ja ∧
    { muster with monate := 13 }.teilnahme = .nein ∧
    { muster with berufsausbildungAbgeschlossen := true }.teilnahme = .offen ∧
    { muster with berufsausbildungAbgeschlossen := true, ausbildungEinschlaegig := .ja }.teilnahme = .nein := by
  decide

/-- **Grenzen der Dauer (beidseitig):** fünf Monate zu kurz, sechs genug, zwölf genug, dreizehn zu lang. -/
theorem dauer_grenzen :
    dauerZulaessig 5 = false ∧ dauerZulaessig 6 = true ∧ dauerZulaessig 12 = true ∧ dauerZulaessig 13 = false := by
  decide

/-- **Grenze der Wochenzeit (beidseitig):** 34 Stunden genau sind erlaubt, eine Minute mehr bis 2026 nicht; ab 2027 entscheidet bis
    40 Stunden der begründete Ausnahmefall, darüber nichts. -/
theorem wochenzeit_grenze :
    wochenzeitZulaessig ⟨2026, 12, 31⟩ 2040 .offen = .ja ∧ wochenzeitZulaessig ⟨2026, 12, 31⟩ 2041 .ja = .nein ∧
    wochenzeitZulaessig ⟨2027, 1, 1⟩ 2041 .ja = .ja ∧ wochenzeitZulaessig ⟨2027, 1, 1⟩ 2041 .offen = .offen ∧
    wochenzeitZulaessig ⟨2027, 1, 1⟩ 2400 .ja = .ja ∧ wochenzeitZulaessig ⟨2027, 1, 1⟩ 2401 .ja = .nein ∧
    wochenzeitZulaessig ⟨2027, 1, 1⟩ 2400 .nein = .nein := by decide

/-- **Grenze des Alters (beidseitig):** Mit 17 Jahren ist das Alter ohne Wertung erfüllt, mit 16 hängt es an der
    besonderen Eignung. -/
theorem alter_grenze (w : Wertung) : alterW 17 w = .ja ∧ alterW 16 w = w := ⟨rfl, rfl⟩

/-- **Satz (feststehend schlägt offen; ausgewiesen, folgt aus dem Kleene-`und` der Definition):** Fehlt eine
    Tatsache des § 7 (Dauer, Inland, einmalig),
    ist die Teilnahme `nein`, wie immer Eignung und Einschlägigkeit gewertet werden. -/
theorem tatsache_fehlt_dann_nein (b : Bewerbung) (h : b.tatsachen = false) : b.teilnahme = .nein := by
  unfold Bewerbung.teilnahme; rw [h]; rfl

/-- `alterW` ist monoton in der Wertung der Eignung. -/
theorem alterW_monoton (a : Nat) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (alterW a w) (alterW a w') := by
  unfold alterW; split
  · exact Wertung.verfeinert_refl _
  · exact h

/-- `ausbildungW` ist monoton in der Wertung der Einschlägigkeit. -/
theorem ausbildungW_monoton (b : Bool) {w w' : Wertung} (h : Wertung.Verfeinert w w') :
    Wertung.Verfeinert (ausbildungW b w) (ausbildungW b w') := by
  unfold ausbildungW; split
  · exact Wertung.nicht_mono h
  · exact Wertung.verfeinert_refl _

/-- **Satz (Monotonie):** Werden die offenen Wertungen (Eignung, Einschlägigkeit) entschieden, bleibt ein schon
    bestimmtes Ergebnis gleich; ein offenes kann bestimmt werden. -/
theorem teilnahme_monoton (b : Bewerbung) (e a : Wertung) (he : Wertung.Verfeinert b.besondereEignung e)
    (ha : Wertung.Verfeinert b.ausbildungEinschlaegig a) :
    Wertung.Verfeinert b.teilnahme { b with besondereEignung := e, ausbildungEinschlaegig := a }.teilnahme :=
  Wertung.und_mono (Wertung.verfeinert_refl _)
    (Wertung.und_mono (Wertung.verfeinert_refl _)
      (Wertung.und_mono (alterW_monoton _ he) (ausbildungW_monoton _ ha)))

/-- **Satz (Novelle 2023, Alter):** Ab 16 Jahren rechnen alte und neue Fassung gleich; was die alte Fassung beim Alter
    bejahte, bejaht auch die neue. -/
theorem alter_novelle_2023 (a : Nat) (w : Wertung) :
    (16 ≤ a → alterWBis2023 a w = alterW a w) ∧ (alterWBis2023 a w = .ja → alterW a w = .ja) := by
  unfold alterWBis2023 alterW
  refine ⟨fun h => ?_, fun h => ?_⟩
  · by_cases h17 : 17 ≤ a
    · simp [h17]
    · simp [h17, h]
  · by_cases h17 : 17 ≤ a
    · simp [h17]
    · by_cases h16 : 16 ≤ a
      · simp_all
      · simp [h17, h16] at h

/-- **Satz (Vorher/Nachher):** Mit 15 Jahren und bejahter besonderer Eignung war die Teilnahme bis 31. 8. 2023
    ausgeschlossen; heute ist das Alter erfüllt. -/
theorem vorher_nachher_fuenfzehn : alterWBis2023 15 .ja = .nein ∧ alterW 15 .ja = .ja := ⟨rfl, rfl⟩

/-- **Grenzen der Erwerbssperre (beidseitig, beide Lesarten):** Erwerbstätigkeit bei der Einsatzstelle bis 1. 9. 2025.
    Vereinbarung am 31. 8. 2026: nach beiden Zählungen gesperrt; am 1. 9. 2026 nach der einen frei, nach § 902 Abs 2 ABGB
    gesperrt, daher `offen`; am 2. 9. 2026 nach beiden frei. Wer noch dort arbeitet, ist immer gesperrt. -/
theorem erwerbssperre_lesarten :
    keineSperreW false (some ⟨2025, 9, 1⟩) ⟨2026, 8, 31⟩ = .nein ∧
    erwerbssperre false (some ⟨2025, 9, 1⟩) ⟨2026, 9, 1⟩ = false ∧
    erwerbssperre902 false (some ⟨2025, 9, 1⟩) ⟨2026, 9, 1⟩ = true ∧
    keineSperreW false (some ⟨2025, 9, 1⟩) ⟨2026, 9, 1⟩ = .offen ∧
    keineSperreW false (some ⟨2025, 9, 1⟩) ⟨2026, 9, 2⟩ = .ja ∧
    keineSperreW true none ⟨2026, 9, 1⟩ = .nein := by decide

/-- Nicht-Leerheit: Die Erwerbssperre macht eine sonst zulässige Bewerbung unzulässig; am Jahrestag bleibt sie offen. -/
example : { muster with frueheresErwerbsende := some ⟨2026, 3, 31⟩ }.teilnahme = .nein ∧
    { muster with frueheresErwerbsende := some ⟨2025, 8, 1⟩ }.teilnahme = .offen := by decide

/-! ## Vereinbarung (§ 12 Abs 1) -/

/-- Was eine Vereinbarung nach § 12 Abs 1 enthält. `ziffern i` sagt, ob die Angabe nach Z `i` (1 bis 9) enthalten
    ist. -/
structure Vereinbarung where
  /-- Schriftlich abgeschlossen (Satz 1). -/
  schriftlich : Bool
  /-- Vor Beginn des Einsatzes abgeschlossen (Satz 1). -/
  vorBeginn : Bool
  /-- Enthält die Angabe nach Z 1 bis 9. -/
  ziffern : Nat → Bool
  /-- Vereinbart die Rückerstattung von Ausbildungskosten (Z 3 verbietet das). -/
  rueckerstattungAusbildungskosten : Bool

/-- Mängel einer Vereinbarung nach § 12 Abs 1. -/
inductive Mangel where
  /-- Nicht schriftlich. -/
  | nichtSchriftlich
  /-- Nicht vor Beginn des Einsatzes geschlossen. -/
  | nichtVorBeginn
  /-- Die Angabe nach Z `z` fehlt. -/
  | fehlt (z : Nat)
  /-- Rückerstattung von Ausbildungskosten vereinbart (Z 3). -/
  | rueckerstattung
  deriving DecidableEq, Repr

/-- § 12 Abs 1: alle Mängel einer Vereinbarung. -/
def Vereinbarung.maengel (v : Vereinbarung) : List Mangel :=
  (if v.schriftlich then [] else [.nichtSchriftlich]) ++
  (if v.vorBeginn then [] else [.nichtVorBeginn]) ++
  ((List.range 9).map (· + 1) |>.filter (fun z => !v.ziffern z) |>.map Mangel.fehlt) ++
  (if v.rueckerstattungAusbildungskosten then [.rueckerstattung] else [])

/-- **Satz (§ 12 Abs 1 Z 3; ausgewiesen, folgt aus der Definition):** Eine Klausel über die Rückerstattung von Ausbildungskosten ist immer ein Mangel, wie
    vollständig die Vereinbarung sonst ist. -/
theorem rueckerstattung_immer_mangel (v : Vereinbarung) (h : v.rueckerstattungAusbildungskosten = true) :
    Mangel.rueckerstattung ∈ v.maengel := by
  simp [Vereinbarung.maengel, h]

/-- Beispiele: eine vollständige Vereinbarung ohne Mangel; ohne Angabe der Freistellung (Z 7) und mit
    Rückerstattungsklausel zwei Mängel. -/
example :
    ({ schriftlich := true, vorBeginn := true, ziffern := fun _ => true,
       rueckerstattungAusbildungskosten := false } : Vereinbarung).maengel = [] ∧
    ({ schriftlich := true, vorBeginn := true, ziffern := fun z => z != 7,
       rueckerstattungAusbildungskosten := true } : Vereinbarung).maengel = [.fehlt 7, .rueckerstattung] := by
  decide

/-! ## Freistellung (§ 13 Abs 1) -/

/-- § 13 Abs 1: Freistellung in Tagen. Zwölf Monate: 25 Tage. Kürzer: 25 · Monate / 12, auf ganze Tage aufgerundet
    (Anteilsrechnung: Lesart, Aufrundung: Satz 3). -/
def freistellungstage (monate : Nat) : Nat :=
  if 12 ≤ monate then 25 else (25 * monate + 11) / 12

/-- **Rechenbeispiele (jede zulässige Dauer):** 6 Monate 13 Tage, 7 Monate 15, 8 Monate 17, 9 Monate 19, 10 Monate
    21, 11 Monate 23, 12 Monate 25. -/
theorem freistellung_tabelle :
    freistellungstage 6 = 13 ∧ freistellungstage 7 = 15 ∧ freistellungstage 8 = 17 ∧ freistellungstage 9 = 19 ∧
    freistellungstage 10 = 21 ∧ freistellungstage 11 = 23 ∧ freistellungstage 12 = 25 := by decide

/-- **Satz (Aufrundung exakt):** Für jede Dauer unter zwölf Monaten ist die Freistellung der auf ganze Tage
    aufgerundete Anteil: nicht weniger als 25 · m / 12 Tage, und weniger als einen Tag mehr. -/
theorem freistellung_aufgerundet (m : Nat) (h : m < 12) :
    25 * m ≤ 12 * freistellungstage m ∧ 12 * freistellungstage m < 25 * m + 12 := by
  unfold freistellungstage
  split <;> omega

/-- **Satz (Monotonie):** Ein längeres Sozialjahr gibt nie weniger Freistellung, und nie mehr als 25 Tage. -/
theorem freistellung_monoton (m m' : Nat) (h : m ≤ m') :
    freistellungstage m ≤ freistellungstage m' ∧ freistellungstage m' ≤ 25 := by
  unfold freistellungstage
  constructor
  · split <;> split <;> omega
  · split <;> omega

/-! ## Freizeit und Strafe (§§ 14, 17) -/

/-- § 14: mindestens 36 Stunden ununterbrochene Freizeit je Kalenderwoche, in Minuten (36 · 60 = 2160). -/
def freizeitGenuegt (minuten : Nat) : Bool := 36 * 60 ≤ minuten

/-- § 14 KJBG-Teil: Unterliegt der Teilnehmende dem KJBG? Ab 18 Jahren steht `nein` fest (§ 3 KJBG: Jugendliche sind
    Personen bis zur Vollendung des 18. Lebensjahres), darunter entscheidet die Wertung. -/
def kjbgW (alter : Nat) (unterliegtKJBG : Wertung) : Wertung :=
  if 18 ≤ alter then .nein else unterliegtKJBG

/-- § 14 mit § 17 Abs 2 Z 1: Liegt ein Verstoß gegen § 14 vor? § 14 gilt nur für Teilnehmende, die nicht dem KJBG
    unterliegen (`kjbgW`). Genügt die Freizeit, ist das Ergebnis `nein`, gleich wie das KJBG gewertet wird. -/
def verstoss14 (alter : Nat) (unterliegtKJBG : Wertung) (laengsteFreizeitMinuten : Nat) : Wertung :=
  Wertung.und (Wertung.nicht (kjbgW alter unterliegtKJBG))
    (Wertung.ofBool !(freizeitGenuegt laengsteFreizeitMinuten))

/-- § 17 Abs 2 Z 1: Höchststrafe für Übertretungen des § 14, in Cent (1 090 Euro). -/
def hoechststrafe14 : Nat := 109000

/-- **Grenzen (beidseitig):** 36 Stunden genügen, eine Minute weniger nicht; eine Strafe von 1 090 Euro liegt im
    Rahmen, 1 090,01 Euro nicht. -/
theorem freizeit_und_strafe_grenzen :
    freizeitGenuegt 2160 = true ∧ freizeitGenuegt 2159 = false ∧
    decide (109000 ≤ hoechststrafe14) = true ∧ decide (109001 ≤ hoechststrafe14) = false := by decide

/-- **Satz (feststehend schlägt offen):** Bei mindestens 36 Stunden Freizeit liegt kein Verstoß vor, auch wenn offen
    ist, ob das KJBG gilt; bei weniger und ab 18 Jahren liegt er vor, ohne Wertung; unter 18 hängt er an der Wertung. -/
theorem verstoss14_ausgaenge (a : Nat) (w : Wertung) :
    verstoss14 a w 2160 = .nein ∧ verstoss14 25 .offen 2159 = .ja ∧ verstoss14 18 .offen 2159 = .ja ∧
    verstoss14 17 .ja 2159 = .nein ∧ verstoss14 17 .nein 2159 = .ja ∧ verstoss14 17 .offen 2159 = .offen := by
  refine ⟨?_, by decide, by decide, by decide, by decide, by decide⟩
  unfold verstoss14 kjbgW
  split <;> cases w <;> decide

/-- **Satz (Erwerbstätigkeit sperrt immer):** Wer bei der Einsatzstelle im Zeitpunkt des Einsatzes erwerbstätig ist,
    ist gesperrt, gleich wann eine frühere Erwerbstätigkeit endete und wann die Vereinbarung geschlossen wurde. -/
theorem erwerbstaetig_sperrt (ende : Option Datum) (abschluss : Datum) :
    keineSperreW true ende abschluss = .nein := by
  simp [keineSperreW, erwerbssperre, erwerbssperre902, Wertung.ofBool]

/-- **Satz (Sperre schlägt offen):** Steht die Sperre fest, ist die Teilnahme `nein`, wie immer Eignung und
    Einschlägigkeit gewertet werden. -/
theorem sperre_dann_nein (b : Bewerbung)
    (h : keineSperreW b.erwerbstaetigBeiStelle b.frueheresErwerbsende b.abschluss = .nein) : b.teilnahme = .nein := by
  unfold Bewerbung.teilnahme; rw [h]
  cases Wertung.ofBool b.tatsachen <;> rfl

/-- **Satz (ab 18 ohne Wertung):** Ab 18 Jahren liegt bei weniger als 36 Stunden Freizeit ein Verstoß gegen § 14 vor,
    wie immer das KJBG gewertet wird. -/
theorem verstoss14_ab_18 (a : Nat) (w : Wertung) (m : Nat) (ha : 18 ≤ a) (hm : m < 2160) :
    verstoss14 a w m = .ja := by
  have h1 : ¬ (36 * 60 ≤ m) := by omega
  simp [verstoss14, kjbgW, freizeitGenuegt, ha, h1, Wertung.nicht, Wertung.und, Wertung.ofBool]

/-- Anwendungen der allgemeinen Sätze auf konkrete Bewerbungen und Zahlen: 13 Monate sind ausgeschlossen
    (`tatsache_fehlt_dann_nein`); wer bei der Einsatzstelle arbeitet, ist ausgeschlossen (`erwerbstaetig_sperrt`,
    `sperre_dann_nein`); mit 16 Jahren wird die offene Teilnahme durch die Eignung bestimmt (`teilnahme_monoton`); sieben
    Monate geben nicht mehr Freistellung als zehn (`freistellung_monoton`); zehn Monate sind aufgerundete 20,83 Tage
    (`freistellung_aufgerundet`); 19 Jahre und 2000 Minuten Freizeit sind ein Verstoß (`verstoss14_ab_18`). -/
example :
    { muster with monate := 13 }.teilnahme = .nein ∧
    { muster with erwerbstaetigBeiStelle := true }.teilnahme = .nein ∧
    Wertung.Verfeinert { muster with alter := 16 }.teilnahme
      { muster with alter := 16, besondereEignung := .ja, ausbildungEinschlaegig := .offen }.teilnahme ∧
    (freistellungstage 7 ≤ freistellungstage 10 ∧ freistellungstage 10 ≤ 25) ∧
    (25 * 10 ≤ 12 * freistellungstage 10 ∧ 12 * freistellungstage 10 < 25 * 10 + 12) ∧
    verstoss14 19 .offen 2000 = .ja :=
  ⟨tatsache_fehlt_dann_nein _ (by decide),
   sperre_dann_nein _ (erwerbstaetig_sperrt _ _),
   teilnahme_monoton { muster with alter := 16 } .ja .offen (by decide) (by decide),
   freistellung_monoton 7 10 (by decide),
   freistellung_aufgerundet 10 (by decide),
   verstoss14_ab_18 19 .offen 2000 (by decide) (by decide)⟩

/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Jede der drei Tatsachen des § 7 schließt für sich allein aus
    (Einsatzstelle nicht im Inland, schon einmal teilgenommen, Dauer außerhalb von sechs bis zwölf Monaten), auch
    wenn Eignung und Einschlägigkeit entschieden sind; sechs und zwölf Monate genügen, fünf und dreizehn nicht. -/
example :
    { muster with einsatzstelleImInland := false }.teilnahme = .nein ∧
    { muster with schonTeilgenommen := true }.teilnahme = .nein ∧
    { muster with monate := 5 }.teilnahme = .nein ∧ { muster with monate := 6 }.teilnahme = .ja ∧
    { muster with monate := 12 }.teilnahme = .ja ∧ { muster with monate := 13 }.teilnahme = .nein ∧
    { muster with alter := 17 }.teilnahme = .ja ∧
    { muster with alter := 16, besondereEignung := .nein }.teilnahme = .nein := by
  decide

/-- Ergänzung aus dem Review von PR #885 (Mutationstest): Die Angaben nach Z 1 und Z 9 des § 12 Abs 1 werden geprüft
    (jede der neun Ziffern, keine zehnte), und fehlen alle, sind es neun Mängel. -/
example :
    ({ schriftlich := true, vorBeginn := true, ziffern := fun z => z != 1 && z != 9,
       rueckerstattungAusbildungskosten := false } : Vereinbarung).maengel = [.fehlt 1, .fehlt 9] ∧
    ({ schriftlich := true, vorBeginn := true, ziffern := fun _ => false,
       rueckerstattungAusbildungskosten := false } : Vereinbarung).maengel =
      [.fehlt 1, .fehlt 2, .fehlt 3, .fehlt 4, .fehlt 5, .fehlt 6, .fehlt 7, .fehlt 8, .fehlt 9] ∧
    ({ schriftlich := false, vorBeginn := false, ziffern := fun _ => true,
       rueckerstattungAusbildungskosten := false } : Vereinbarung).maengel = [.nichtSchriftlich, .nichtVorBeginn] := by
  decide

/-! Grenztage und Grenzzahlen (Gegenproben zur Mutationsprüfung). -/
example : varianteEhrenamtVereinbarung ⟨2027, 1, 1⟩ abNovelle2027 100 true false = some .ja := by decide

end AustrianLawLean.FreiwG.Sozialjahr
