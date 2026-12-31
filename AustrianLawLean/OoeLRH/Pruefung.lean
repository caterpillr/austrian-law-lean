import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumZurueck

/-!
# Oberösterreich, Landesrechnungshof: Prüfprogramm, Klubaufträge, Stellungnahmen, Berichte und Leitung (Oö. Landesrechnungshofgesetz 2013)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026 (Oö. Landesrechnungshofgesetz 2013, Gesetzesnummer `20000737`).
Gerechnet werden die Stellen in der Fassung seit dem Stichtag (RIS-Dokumentnummern): § 2 `LOO40013993` (seit 1. Jänner 2014), § 4
`LOO40013995` (seit 1. Jänner 2014), § 6 `LOO40013997` (seit 1. Jänner 2014), § 8 `LOO40013999` (seit 1. Jänner 2014), § 9 Abs 2
`LOO40018545` (seit 1. Februar 2018), § 11 `LOO40014002` (seit 1. Jänner 2014). Vor dem Stichtag antworten die Funktionen mit `offen`.
Die Fassung des § 3 (seit 1. September 2026) und des § 7 (seit 1. September 2025) ist hier nicht gerechnet.

Zitate (wörtlich, Normtext der Fassung):
* **§ 2 Abs 2 Satz 2:** „Das jährliche Prüfprogramm des Landesrechnungshofs darf nicht mehr als drei Initiativprüfungen im Sinn des § 4 Abs. 1 Z 1 im Bereich der Gemeindeprüfung gemäß Abs. 1 Z 8 bis 12 vorsehen, wobei Querschnittsprüfungen, … nur als eine einzige Prüfung im Sinn dieser Bestimmung gelten.“
* **§ 4 Abs 5 Satz 2:** „In jedem Kalenderjahr dürfen nur je zwei derartige Anträge vom Landtag bzw. der Landesregierung gestellt werden.“
* **§ 4 Abs 8 Satz 1:** „Solang der Landesrechnungshof über eine Sonderprüfung nach Abs. 3 Z 5 keinen Bericht vorgelegt hat, kann ein weiterer Prüfungsauftrag vom selben Klub nur erteilt werden, wenn seit dem Eingang des noch nicht erledigten Verlangens mindestens sechs Monate vergangen sind.“
* **§ 6 Abs 5:** „… Gelegenheit zur Abgabe einer schriftlichen Stellungnahme zum vorläufigen Ergebnis – soweit gesetzlich nicht eine längere Frist bestimmt ist – binnen sechs Wochen zu geben; bei Prüfungen nach § 2 Abs. 1 Z 8 bis 17 beträgt die Stellungnahmefrist drei Monate.“
* **§ 8 Abs 1 Satz 1:** „Der Landesrechnungshof hat dem Landtag … jährlich bis spätestens 15. April einen zusammenfassenden Bericht über seine Tätigkeit im vorangegangenen Kalenderjahr zu erstatten.“
* **§ 9 Abs 2 (Verfassungsbestimmung):** „Sofern der Kontrollausschuss nicht einen längeren Zeitraum festlegt, hat der Landesrechnungshof spätestens zwölf Monate nach dem Beschluss im Kontrollausschuss dem Landtag über die Folgeprüfung Bericht zu erstatten.“
* **§ 11 Abs 4:** „Die Amtsperiode der Direktorin bzw. des Direktors des Landesrechnungshofs beträgt sechs Jahre.“ und „mit Ablauf des 31. Dezember des Jahres, in dem die Direktorin bzw. der Direktor des Landesrechnungshofs das 65. Lebensjahr vollendet“
* **§ 11 Abs 5 Z 1 und Z 3:** „Spätestens 14 Monate vor dem Ablauf der Bestellungsdauer … hat die Präsidialkonferenz … einen Beschluss über ihre bzw. seine Wiederbestellung zu fassen.“ Z 3: „Liegt bis spätestens 14 Monate vor dem Ablauf … kein einstimmiger Vorschlag … vor oder beschließt der Landtag … bis spätestens 12 Monate vor dem Ablauf … nicht ihre bzw. seine Wiederbestellung, ist die Funktion unverzüglich neu auszuschreiben.“

**Zählweise (Lesart).** Monate und Jahre werden als Kalendermonate und -jahre gezählt (`Datum.plusJahre`, `Datum.plusMonate`); Tage
(sechs Wochen) ab dem Tag nach der Bekanntgabe, der Tag selbst zählt nicht mit (Lesart).

**Verschiebung (Lesart).** Der Text sagt nichts zu Samstags-, Sonntags- oder Feiertagsenden. Die Fristen rechnen beide Enden
(`Fristende.rechtzeitigMitOderOhneVerschiebung`), auch beim festen Tag 15. April. Bei der rückwärts gerechneten Frist des § 11 Abs 5 Z 1 ist,
fällt der Tag auf ein Wochenende oder einen Feiertag, die Zeit ab dem vorangehenden Werktag bis zu diesem Tag `offen`.

**Vorbehalt bei § 6 Abs 5.** „soweit gesetzlich nicht eine längere Frist bestimmt ist“: andere Gesetze mit längerer Frist sind nicht
geprüft; die Funktion rechnet nur das Oö. Landesrechnungshofgesetz.

## Rechtsprechung

Abfrage im RIS am 30. Dezember 2026 (Begriffe „Landesrechnungshof“ und „Landesrechnungshofgesetz“, Vfgh, Vwgh, Lvwg): Die Suche nach
Suchworten in den Rechtssätzen des Vfgh ergibt zwei Treffer (KR1/2021 und G221/2022), beide zum Steiermärkischen Landesrechnungshof
(Prüfzuständigkeit kraft Vertrags); die gerechneten Stellen berühren sie nach den Rechtssätzen nicht. Sonst kein Treffer.
Eine Abfrage je Paragraph fehlt noch. Die Zählweisen und die Verschiebung sind Lesarten, keine Auslegung aus der Rechtsprechung.

## Geltungsbeginn

`fassungStichtagOoe` (1. Jänner 2014) gilt für §§ 2, 4, 6, 8 und 11; `fassungStichtagFolgepruefung` (1. Februar 2018) für § 9 Abs 2.
Ein Ereignis vor dem Stichtag ist `offen`.

## Befunde

* **Das Prüfprogramm ist beschränkt:** Mehr als drei Initiativprüfungen im Bereich der Gemeindeprüfung sind nicht zulässig; wie mehrere
  Querschnittsprüfungen zählen, lässt der Text offen. `initiativpruefungenNichtEntgegen` sagt nur dann `nein`, wenn jede Lesart über drei
  kommt, und `ja` nur, wenn jede Lesart bei höchstens drei bleibt.
* **Ein Klub-Auftrag steht nur nicht entgegen:** Der Satz „kann … nur erteilt werden, wenn …“ nennt eine notwendige Bedingung; erfüllt
  ist sie nicht schon ein Auftrag. Die Funktion antwortet deshalb nur, ob die Sechs-Monats-Sperre einen Auftrag hindert.
* **Die Frist für Stellungnahmen wird nach Prüfart verlängert:** Drei Monate bei Gemeinden (§ 2 Abs 1 Z 8 bis 17), sechs Wochen sonst.
* **Die Wiederbestellung hat eine Vorfrist von 14 Monaten:** Der Beschluss der Präsidialkonferenz muss spätestens 14 Kalendermonate vor
  dem Ablauf fallen (`wiederbestellungBeschlussRechtzeitig`, am Monatsende zurück gezählt).

## Nicht modelliert

* § 1, § 2 Abs 1 Z 1 bis 21 (Zuständigkeiten nach Gebarung, Gemeindegröße und Beteiligung) und Abs 3 bis 6: Zuständigkeiten, Auftrag
  des Landtags oder der Landesregierung, Meinungsverschiedenheiten (Verfassungsgerichtshof). Die Einwohnergrenze von 10 000 ist im Text
  nur an die Aufgabe gebunden; die Gemeindegröße wird nicht gerechnet.
* § 3 (Prüfungsmaßstab, Verhältnismäßigkeit, Stichproben), § 4 Abs 3 bis 4 und 6, 7 (Verlangen, Schriftform, Weitergabe), § 4 Abs 9
  (Gutachten im Aufsichtsbereich), § 5 (Unionsrecht).
* § 4 Abs 5 Satz 3 (weitere Voraussetzung für Anträge: auffällige Entwicklung bei Schulden oder Haftungen).
* § 4 Abs 3 Z 2 (ein Viertel der Abgeordneten) und Z 5 (Klub, Quorum): Anspruch ohne Frist.
* § 6 Abs 2 bis 4 (Befugnisse, Auskunftspflicht: „unverzüglich“ ohne feste Frist).
* § 7 und § 7a (Vertraulichkeit, Datenschutz): die Einschränkungen der Rechte der betroffenen Personen (Auskunft, Berichtigung,
  Löschung, Widerspruch) sind Rechtsfolgen ohne Zahl. Sie stehen als eigener Befund für später offen.
* § 8 Abs 2 bis 6 (Berichtsarten, Empfänger), § 9 Abs 1 und 3 (Rederecht, Teilnahme): keine Frist.
* § 10 (Organisation, Voranschlag bis 31. Mai, Personalausstattung): Ordnungsfristen ohne Folge; „bis 31. Mai“ ist ein Termin des
  Direktors, der nicht gerechnet wird, weil der Text keine Folge nennt.
* § 11 Abs 5 Z 3 (zwölf Monate vor dem Ablauf; Neuausschreibung): Die Frist ist in der Fassung vorhanden, aber das Modell hat für
  diesen Fall keine eigene Funktion. Offen für das nächste Paket.
* § 12 (Personal: Stellenplan, Aufnahme nach öffentlicher Ausschreibung), § 13 (Geschäftsordnung, keine Frist), § 14 (Übergangs- und Schlussbestimmungen).


## Stellen

@nicht-modelliert 20000737/p2/abs1: Aufgabenkatalog des Landesrechnungshofs
@nicht-modelliert 20000737/p2/abs2/satz1: Vorrang bestimmter Prüfungen, ohne Maß
@nicht-modelliert 20000737/p2/abs3-6: Auftragsvorbehalte, weitere Aufgaben und Meinungsverschiedenheiten, nicht ausgearbeitet
@nicht-modelliert 20000737/p4@LOO40013995/abs1-4: Arten und Anlässe der Prüfungen, in diesem Paket nicht ausgearbeitet
@nicht-modelliert 20000737/p4@LOO40013995/abs5/satz1: Anlass der Sonderprüfung in größeren Gemeinden, nicht ausgearbeitet
@nicht-modelliert 20000737/p4@LOO40013995/abs5/satz3: nur bei auffälliger Entwicklung bei Schulden, Wertung
@nicht-modelliert 20000737/p4@LOO40013995/abs6-7: Form und Weg der Prüfungsaufträge, nicht ausgearbeitet
@nicht-modelliert 20000737/p4@LOO40013995/abs8/satz2-4: Reihenfolge bei gleichzeitigen Aufträgen und Zurückweisung, nicht ausgearbeitet
@nicht-modelliert 20000737/p4@LOO40013995/abs9: Gutachten im Rahmen der Aufsicht, nicht ausgearbeitet
@nicht-modelliert 20000737/p6/abs1-4: Verkehr, Befugnisse und Auskunftspflichten, nicht ausgearbeitet
@nicht-modelliert 20000737/p6/abs5/satz1: Mitteilung des Ergebnisses an die geprüfte Stelle
@nicht-modelliert 20000737/p6/abs5/satz3: Berücksichtigung der Stellungnahme im Bericht
@nicht-modelliert 20000737/p8/abs1/satz2-3: Kenntnisbringung an die Landesregierung und Inhalt des Berichts
@nicht-modelliert 20000737/p8/abs2-6: Zuleitung, Inhalt und Form der Berichte, nicht ausgearbeitet
@nicht-modelliert 20000737/p9@LOO40018545/abs1: Teilnahme des Direktors an den Verhandlungen
@nicht-modelliert 20000737/p9@LOO40018545/abs2/satz1-2: Beschluss des Kontrollausschusses zur Folgeprüfung, Eingabe `beschluss`
@nicht-modelliert 20000737/p9@LOO40018545/abs2/satz4-6: Inhalt und Veröffentlichung des Folgeberichts
@nicht-modelliert 20000737/p9@LOO40018545/abs3: Rechte im Landtag und Änderungsvermerk
@nicht-modelliert 20000737/p11/abs1-3: Bestellung, Voraussetzungen und Gelöbnis, nicht ausgearbeitet
@nicht-modelliert 20000737/p11/abs4/z1-3: andere Endgründe als das Alter, nicht ausgearbeitet
@nicht-modelliert 20000737/p11/abs4/z5: Amtsverlust durch Erkenntnis, nicht ausgearbeitet
@nicht-modelliert 20000737/p11/abs5/satz1: Einleitung zur Wiederbestellung
@nicht-modelliert 20000737/p11/abs5/z1/satz2: vereinfachte Beschlussfassung im Landtag bei einstimmigem Vorschlag
@nicht-modelliert 20000737/p11/abs5/z2-3: Landtagsbeschluss und Folge ohne einstimmigen Vorschlag, nicht ausgearbeitet
@nicht-modelliert 20000737/p11/abs6-8: Verantwortung, Bezüge und Vertretung, nicht ausgearbeitet
-/

-- Modultabelle: § 2 Abs 2 (Prüfprogramm, drei Gemeindeprüfungen), § 4 Abs 8 (Klubaufträge, sechs Monate), § 6 Abs 5 (Stellungnahme sechs Wochen oder drei Monate), § 8 Abs 1 (Tätigkeitsbericht 15. April), § 9 Abs 2 (Folgeprüfung zwölf Monate), § 11 Abs 4 und 5 (Amtsperiode sechs Jahre, Altersende, 14 Monate) des Oö. Landesrechnungshofgesetzes 2013 | `beispiel_ooe_initiativ`, `beispiel_ooe_klub`, `beispiel_ooe_stellungnahme`, `beispiel_ooe_direktor`, `beispiel_ooe_folgepruefung`, `beispiel_ooe_taetigkeitsbericht`

namespace AustrianLawLean.OoeLRH.Pruefung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)

/-- Stichtag der §§ 2, 4, 6, 8 und 11 (seit 1. Jänner 2014). -/
def fassungStichtagOoe : Datum := ⟨2014, 1, 1⟩

/-- Stichtag des § 9 Abs 2 (seit 1. Februar 2018, `LOO40018545`). -/
def fassungStichtagFolgepruefung : Datum := ⟨2018, 2, 1⟩

/-- Frist-Hemmung im Frühjahr 2020 (22. März bis 30. April 2020): berührt eine Frist diesen Zeitraum, ist die Antwort `offen`
(vorsorglich; die COVID-19-Gesetze sind hier nicht unmittelbar geprüft, siehe Kopf). -/
def fruehjahr2020Beruehrt (anfang ende : Datum) : Bool :=
  Datum.le anfang ⟨2020, 4, 30⟩ && Datum.le ⟨2020, 3, 22⟩ ende

/-- § 2 Abs 2 Satz 2: Das Prüfprogramm darf „nicht mehr als drei Initiativprüfungen“ im Bereich der Gemeinden nach Abs 1 Z 8 bis 12
vorsehen. Querschnittsprüfungen (`querschnitte`, Teil von `anzahl`) gelten „nur als eine einzige Prüfung“; wie viele es dann sind, ist offen
(zwei Lesarten), mindestens aber eine. Ohne Querschnitt: `ja` bei höchstens drei, `nein` bei mehr. Mit Querschnitt: `ja`, wenn schon
`anzahl` höchstens drei ist; `nein`, wenn auch alle Querschnitte als eine gezählt mehr als drei sind; sonst `offen`. `offen` auch bei mehr Querschnitten als Prüfungen oder vor dem Stichtag. Stelle: § 2 Abs 2 Satz 2.
@key 20000737/p2/abs2/satz2 -/
def initiativpruefungenNichtEntgegen (tag : Datum) (anzahl querschnitte : Nat) : Wertung :=
  if Datum.lt tag fassungStichtagOoe || querschnitte > anzahl then .offen
  else if querschnitte = 0 then (if anzahl ≤ 3 then .ja else .nein)
  else if anzahl ≤ 3 then .ja else if anzahl - querschnitte + 1 > 3 then .nein else .offen

/-- § 4 Abs 8 Satz 1: Solange ein Sonderprüfungs-Bericht zu einem Klub-Verlangen fehlt, kann ein weiterer Auftrag desselben Klubs „nur erteilt
werden, wenn … mindestens sechs Monate vergangen sind“. Ist kein Bericht vorgelegt (`berichtVorgelegt = false`) und ist die Frist von sechs
Monaten ab dem Eingang des offenen Verlangens (`eingang`) am Tag `neu` nicht verstrichen, `nein`. Sonst `ja`: die Sperre steht nicht
entgegen, nicht „zulässig“ (weitere Voraussetzungen wie die Reihenfolge des Vorrangs sind nicht gerechnet). Stelle: § 4 Abs 8 Satz 1.
@key 20000737/p4@LOO40013995/abs8/satz1 -/
def klubAuftragNichtEntgegen (eingang neu : Datum) (berichtVorgelegt : Bool) : Wertung :=
  if Datum.lt neu fassungStichtagOoe || Datum.lt neu eingang then .offen
  else if berichtVorgelegt then .ja
  else if Datum.lt (eingang.plusMonate 6) neu then .ja
  else if Datum.lt neu (eingang.plusMonate 6) then .nein
  else .offen

/-- § 4 Abs 5 Satz 2: „In jedem Kalenderjahr dürfen nur je zwei derartige Anträge vom Landtag bzw. der Landesregierung gestellt werden“.
`bisherImJahr` ist die Zahl der bereits gestellten Anträge desselben Organs im Kalenderjahr. `ja`: weniger als zwei, der Satz steht nicht
entgegen; `nein`: zwei oder mehr. Stelle: § 4 Abs 5 Satz 2.
@key 20000737/p4@LOO40013995/abs5/satz2 -/
def antragZahlNichtEntgegen (tag : Datum) (bisherImJahr : Nat) : Wertung :=
  if Datum.lt tag fassungStichtagOoe then .offen
  else if bisherImJahr < 2 then .ja else .nein

/-- § 6 Abs 5: Die geprüfte Stelle hat „binnen sechs Wochen“ Gelegenheit zur Stellungnahme, bei Prüfungen nach § 2 Abs 1 Z 8 bis 17
(`gemeindePruefung`, Tatsache) „drei Monate“. Gerechnet ab dem Tag der Bekanntgabe (`bekanntgabe`), der Tag selbst zählt nicht mit (Lesart).
Eine längere gesetzliche Frist geht vor (Vorbehalt des Textes):
steht nicht fest, dass es keine gibt (`keineLaengereFrist`), wird aus `nein` ein `offen`. Am Eingang `eingang`: `ja` bis zum rechnerischen Ende, `nein`
nach dem verschobenen, dazwischen `offen`. Stelle: § 6 Abs 5.
@key 20000737/p6/abs5/satz2 -/
def stellungnahmeRechtzeitig (bekanntgabe eingang : Datum) (gemeindePruefung : Bool) (keineLaengereFrist : Wertung) : Wertung :=
  let rechnerisch := if gemeindePruefung then bekanntgabe.plusMonate 3 else bekanntgabe.plusTage 42
  if Datum.lt bekanntgabe fassungStichtagOoe || Datum.lt eingang bekanntgabe
      || fruehjahr2020Beruehrt bekanntgabe rechnerisch then .offen
  else match Fristende.rechtzeitigMitOderOhneVerschiebung rechnerisch eingang with
    | .nein => if keineLaengereFrist = .ja then .nein else .offen
    | e => e

/-- § 8 Abs 1 Satz 1: Der Tätigkeitsbericht über das vorangegangene Kalenderjahr ist „jährlich bis spätestens 15. April“ zu erstatten; `jahr`
ist das Jahr des 15. April. Ob der Tag auf den nächsten Werktag rückt, sagt der Text nicht, darum beide Enden: `ja` bis 15. April, `nein`
nach dem verschobenen Tag, dazwischen `offen`. Für 2020 `offen` (Frühjahr 2020). Stelle: § 8 Abs 1.
@key 20000737/p8/abs1/satz1 -/
def taetigkeitsberichtRechtzeitig (jahr : Nat) (zuleitung : Datum) : Wertung :=
  if Datum.lt zuleitung fassungStichtagOoe || fruehjahr2020Beruehrt ⟨jahr, 1, 1⟩ ⟨jahr, 4, 15⟩ then .offen
  else Fristende.rechtzeitigMitOderOhneVerschiebung ⟨jahr, 4, 15⟩ zuleitung

/-- § 9 Abs 2: Die Folgeprüfung nach einem Beschluss des Kontrollausschusses ist binnen „spätestens zwölf Monate nach dem Beschluss“ (`beschluss`)
zu berichten, „sofern der Kontrollausschuss nicht einen längeren Zeitraum festlegt“ (`laengerFestgelegt`, Tatsache). Dann `ja` bis zwölf Monate nach
dem Beschluss und danach `offen`, weil die Länge nicht im Text steht. Sonst die Zählung mit `plusJahre 1` und der Verschiebung als Lesart. Stelle: § 9 Abs 2.
@key 20000737/p9@LOO40018545/abs2/satz3 -/
def folgepruefungBericht (beschluss tag : Datum) (laengerFestgelegt : Bool) : Wertung :=
  let rechnerisch := beschluss.plusJahre 1
  if Datum.lt beschluss fassungStichtagFolgepruefung || Datum.lt tag beschluss
      || fruehjahr2020Beruehrt beschluss rechnerisch then .offen
  else if laengerFestgelegt then (if Datum.le tag rechnerisch then .ja else .offen)
  else Fristende.rechtzeitigMitOderOhneVerschiebung rechnerisch tag

/-- § 11 Abs 4 Satz 1 und Z 4: Die Amtsperiode beträgt sechs Jahre ab dem Amtsantritt (`antritt`, Lesart). `ja`: läuft am Tag `tag` noch;
`nein`: abgelaufen; am Tag des Ablaufs `offen` (Zählweise). Stelle: § 11 Abs 4 Satz 1.
@key 20000737/p11/abs4/satz1 -/
def direktorAmtsperiodeLaeuft (antritt tag : Datum) : Wertung :=
  if Datum.lt antritt fassungStichtagOoe || Datum.lt tag antritt then .offen
  else
    let ende := antritt.plusJahre 6
    if Datum.lt tag ende then .ja
    else if Datum.lt ende tag then .nein
    else .offen

/-- § 11 Abs 4 Z 4: Das Amt endet „mit Ablauf des 31. Dezember des Jahres, in dem“ die Direktorin bzw. der Direktor das 65. Lebensjahr vollendet
(das Jahr der Vollendung, am Vortag des 65. Geburtstags gezählt; Lesart). Bis zu diesem 31. Dezember `nein` (nicht durch Alter beendet; andere Endgründe sind nicht geprüft), danach `ja`. `antritt` ist der Beginn der laufenden Amtsperiode: Der Satz gilt „vor Ablauf der
Amtsperiode“. Läuft sie vor dem 31. Dezember ab, `nein`; fällt beides zusammen, `offen`. Stelle: § 11 Abs 4 Z 4.
@key 20000737/p11/abs4/satz2
@key 20000737/p11/abs4/z4 -/
def direktorAmtNachAlterBeendet (geburt antritt tag : Datum) : Wertung :=
  if Datum.lt tag fassungStichtagOoe || Datum.lt tag geburt || Datum.lt antritt fassungStichtagOoe || Datum.lt tag antritt then .offen
  else
    let ende : Datum := ⟨(geburt.plusJahre 65).vortag.jahr, 12, 31⟩
    let periodenEnde := antritt.plusJahre 6
    if Datum.le tag ende then .nein
    else if Datum.lt ende periodenEnde.vortag then .ja
    else if Datum.lt periodenEnde ende then .nein
    else .offen

/-- § 11 Abs 5 Z 1: Der Beschluss über die Wiederbestellung ist „spätestens 14 Monate vor dem Ablauf der Bestellungsdauer“ zu fassen. Die Frist
endet 14 Kalendermonate vor dem Ablauf (`ablauf`, der Tag, an dem die Bestellungsdauer abläuft, Lesart; am Monatsende zurück,
`DatumZurueck.monateZurueck`, Lesart). `ja`, wenn der Beschluss (`beschluss`) an oder vor diesem Tag liegt, `nein` danach; fällt der Tag auf
ein Wochenende oder einen Feiertag, ist die Zeit nach dem vorangehenden Werktag bis zu diesem Tag `offen`; ebenso für 2020 `offen`, wenn
der Tag im Zeitraum des Frühjahrs 2020 liegt. Stelle: § 11 Abs 5 Z 1.
@key 20000737/p11/abs5/z1/satz1 -/
def wiederbestellungBeschlussRechtzeitig (ablauf beschluss : Datum) : Wertung :=
  if Datum.lt beschluss fassungStichtagOoe || Datum.lt ablauf ⟨2000, 1, 1⟩
      || fruehjahr2020Beruehrt (DatumZurueck.monateZurueck ablauf 14) (DatumZurueck.monateZurueck ablauf 14) then .offen
  else
    let f := (DatumZurueck.monateZurueck ablauf 14).toTag
    let s := Fristende.vorangehenderTagAvg (Fristende.argKalender .offen) f
    (Fristende.Ende.aus s f).rechtzeitig beschluss.toTag

/-! ## Beispiele -/

/-- **Beispiel (Prüfprogramm):** Vier Gemeindeprüfungen ohne Querschnitt überschreiten die Grenze, `nein`. Zwei Querschnittsprüfungen
unter vier: je nach Lesart drei oder vier, `offen`; unter drei in jedem Fall `ja`. Zwei unter zehn: auch zusammen als eine sind es neun,
`nein`. Mehr Querschnitte als Prüfungen ist unmöglich, `offen`. -/
theorem beispiel_ooe_initiativ :
    initiativpruefungenNichtEntgegen ⟨2026, 1, 15⟩ 4 0 = .nein ∧
      initiativpruefungenNichtEntgegen ⟨2026, 1, 15⟩ 4 2 = .offen ∧
      initiativpruefungenNichtEntgegen ⟨2026, 1, 15⟩ 3 2 = .ja ∧
      initiativpruefungenNichtEntgegen ⟨2026, 1, 15⟩ 10 2 = .nein ∧
      initiativpruefungenNichtEntgegen ⟨2026, 1, 15⟩ 2 3 = .offen := by
  decide +kernel

/-- **Beispiel (Klubauftrag):** Das offene Verlangen ist am 15. Jänner 2026 eingegangen. Ein neuer Auftrag desselben Klubs am 14. Juli 2026:
die Sperre gilt, `nein`. Am 15. Juli 2026 ist der Tag, an dem die sechs Monate enden, `offen`; ab 16. Juli `ja`. Ist der
Bericht schon vorgelegt, gilt die Sperre nicht: `ja`. -/
theorem beispiel_ooe_klub :
    klubAuftragNichtEntgegen ⟨2026, 1, 15⟩ ⟨2026, 7, 14⟩ false = .nein ∧
      klubAuftragNichtEntgegen ⟨2026, 1, 15⟩ ⟨2026, 7, 15⟩ false = .offen ∧
      klubAuftragNichtEntgegen ⟨2026, 1, 15⟩ ⟨2026, 7, 16⟩ false = .ja ∧
      klubAuftragNichtEntgegen ⟨2026, 1, 15⟩ ⟨2026, 2, 1⟩ true = .ja := by
  decide +kernel

/-- **Beispiel (Stellungnahme, Gemeinde):** Bekanntgabe am Montag, 2. Februar 2026; drei Monate bis Samstag, 2. Mai 2026, verschoben auf
Montag, 4. Mai 2026 (Lesart). Am 2. Mai rechtzeitig, am 4. Mai `offen`, am 5. Mai zu spät. Ohne Gemeindeprüfung (sechs Wochen) endet es
am Montag, 16. März 2026. Gerechnet ist, dass kein anderes Gesetz eine längere Frist bestimmt. -/
theorem beispiel_ooe_stellungnahme :
    stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 5, 2⟩ true .ja = .ja ∧
      stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 5, 4⟩ true .ja = .offen ∧
      stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 5, 5⟩ true .ja = .nein ∧
      stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 16⟩ false .ja = .ja ∧
      stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 17⟩ false .ja = .nein ∧
      stellungnahmeRechtzeitig ⟨2026, 2, 2⟩ ⟨2026, 3, 17⟩ false .offen = .offen := by
  decide +kernel

/-- **Beispiel (Leitung):** Amtsantritt am 1. April 2026; sechs Jahre sind am 1. April 2032 vollendet. Am 31. März 2032 läuft die Periode noch,
am 1. April 2032 ist es offen (Zählweise), danach ist sie abgelaufen. Geboren am 15. Juni 1961: am 31. Dezember 2026 noch im Amt, ab 1. Jänner
2027 nicht mehr. -/
theorem beispiel_ooe_direktor :
    direktorAmtsperiodeLaeuft ⟨2026, 4, 1⟩ ⟨2032, 3, 31⟩ = .ja ∧
      direktorAmtsperiodeLaeuft ⟨2026, 4, 1⟩ ⟨2032, 4, 1⟩ = .offen ∧
      direktorAmtsperiodeLaeuft ⟨2026, 4, 1⟩ ⟨2032, 4, 2⟩ = .nein ∧
      direktorAmtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2022, 4, 1⟩ ⟨2026, 12, 31⟩ = .nein ∧
      direktorAmtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2022, 4, 1⟩ ⟨2027, 1, 1⟩ = .ja ∧
      direktorAmtNachAlterBeendet ⟨1961, 1, 1⟩ ⟨2022, 4, 1⟩ ⟨2025, 12, 31⟩ = .nein ∧
      direktorAmtNachAlterBeendet ⟨1961, 1, 1⟩ ⟨2022, 4, 1⟩ ⟨2026, 1, 1⟩ = .ja ∧
      direktorAmtNachAlterBeendet ⟨1970, 6, 15⟩ ⟨2020, 3, 1⟩ ⟨2036, 1, 1⟩ = .nein ∧
      direktorAmtNachAlterBeendet ⟨1962, 6, 15⟩ ⟨2022, 1, 1⟩ ⟨2028, 1, 1⟩ = .offen ∧
      direktorAmtNachAlterBeendet ⟨1962, 6, 15⟩ ⟨2022, 1, 2⟩ ⟨2028, 1, 1⟩ = .ja ∧
      direktorAmtNachAlterBeendet ⟨1961, 6, 15⟩ ⟨2013, 12, 31⟩ ⟨2027, 1, 1⟩ = .offen := by
  decide +kernel

/-- Grenzen: erster Tag der Fassung, und Periodenende am 31. Dezember des Altersjahres (beides fällt zusammen). -/
example : direktorAmtNachAlterBeendet ⟨1960, 5, 1⟩ ⟨2014, 1, 1⟩ ⟨2014, 1, 1⟩ = .nein ∧
    direktorAmtNachAlterBeendet ⟨1963, 5, 1⟩ ⟨2022, 12, 31⟩ ⟨2029, 1, 15⟩ = .offen := by decide +kernel

/-- **Beispiel (Wiederbestellung):** Die Bestellung läuft am 1. April 2032 ab. Der Beschluss muss spätestens am 1. Februar 2031 gefasst sein
(14 Kalendermonate zurück), einem Samstag. Am Freitag, 31. Jänner 2031, `ja`, am Samstag, 1. Februar, `offen`, am 2. Februar `nein`. -/
theorem beispiel_ooe_wiederbestellung :
    wiederbestellungBeschlussRechtzeitig ⟨2032, 4, 1⟩ ⟨2031, 2, 2⟩ = .nein ∧
      wiederbestellungBeschlussRechtzeitig ⟨2032, 4, 1⟩ ⟨2031, 1, 31⟩ = .ja ∧
      wiederbestellungBeschlussRechtzeitig ⟨2032, 4, 1⟩ ⟨2031, 2, 1⟩ = .offen := by
  decide +kernel

/-- **Beispiel (Tätigkeitsbericht und Anträge):** Der Bericht 2026 ist am 15. April 2026 rechtzeitig, am 16. April zu spät. Nach einem
Antrag im Kalenderjahr steht der Satz einem weiteren nicht entgegen, nach zwei schon. -/
theorem beispiel_ooe_taetigkeitsbericht :
    taetigkeitsberichtRechtzeitig 2026 ⟨2026, 4, 15⟩ = .ja ∧
      taetigkeitsberichtRechtzeitig 2026 ⟨2026, 4, 16⟩ = .nein ∧
      antragZahlNichtEntgegen ⟨2026, 1, 15⟩ 1 = .ja ∧
      antragZahlNichtEntgegen ⟨2026, 1, 15⟩ 2 = .nein := by
  decide +kernel

/-- **Beispiel (Folgeprüfung):** Beschluss am 10. März 2026, Bericht spätestens am 10. März 2027 (Mittwoch); am 11. März 2027 zu spät. Hat der
Kontrollausschuss einen längeren Zeitraum festgelegt, ist es `offen`. -/
theorem beispiel_ooe_folgepruefung :
    folgepruefungBericht ⟨2026, 3, 10⟩ ⟨2027, 3, 10⟩ false = .ja ∧
      folgepruefungBericht ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ false = .nein ∧
      folgepruefungBericht ⟨2026, 3, 10⟩ ⟨2027, 3, 11⟩ true = .offen := by
  decide +kernel

end AustrianLawLean.OoeLRH.Pruefung
