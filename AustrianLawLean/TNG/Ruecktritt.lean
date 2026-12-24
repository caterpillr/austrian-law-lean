import AustrianLawLean.TNG.Begriffe
import AustrianLawLean.ARG.Feiertage
import AustrianLawLean.Grundlagen.Fristende

/-!
# Teilzeitnutzungsgesetz 2011: Rücktrittsfrist, Informationsmängel und Erstreckung des Rücktritts

Quelle: RIS, Teilzeitnutzungsgesetz 2011 (TNG 2011), BGBl. I Nr. 8/2011, Gesetzesnummer 20007145, Fassung vom
11. Dezember 2026, CC BY 4.0. Die §§ 6 Abs 4 und 5, 8 bis 11, 13 und 14 gelten in dieser Form seit 23. Februar 2011
(§ 6 in der Fassung BGBl. I Nr. 50/2016 seit 1. Juli 2016; die Novelle betraf nur Abs 1).

**§ 6 Abs 4 und 5 TNG 2011** (NOR40182075): Abs 4: „Vor Abschluss des Vertrags hat der Unternehmer den Verbraucher
ausdrücklich auf das Rücktrittsrecht und auf die Rücktrittsfrist nach § 8 sowie auf das während der Rücktrittsfrist
geltende Anzahlungsverbot nach § 12 aufmerksam zu machen. Die entsprechenden Vertragsbestimmungen sind vom Verbraucher
gesondert zu unterzeichnen.“ Abs 5: „Das Vertragsdokument muss ein gesondertes Formblatt für den Rücktritt gemäß Anhang V
der Teilzeitnutzungs-Richtlinie 2008/122/EG enthalten, das der Unternehmer entsprechend der im Formblatt gegebenen
Anleitung ausgefüllt hat.“

**§ 8 TNG 2011** (NOR40126621): Abs 1: „Der Verbraucher kann binnen 14 Tagen ohne Angabe von Gründen von einem in § 1
genannten Vertrag oder von einem auf den Abschluss eines dieser Verträge gerichteten Vorvertrag zurücktreten.“ Abs 2:
„Die Frist zum Rücktritt beginnt 1. mit dem Tag des Abschlusses des Vertrags oder des verbindlichen Vorvertrags oder 2.
mit dem Tag, an dem der Verbraucher das Dokument über den Vertrag oder den verbindlichen Vorvertrag erhält, sofern dieser
nach dem in Z 1 genannten Zeitpunkt liegt.“ Abs 3: „Hat der Verbraucher nicht nur einen Teilzeitnutzungsvertrag, sondern
auch einen Tauschsystemvertrag, der ihm gleichzeitig mit dem Teilzeitnutzungsvertrag angeboten wurde, oder darauf
gerichtete Vorverträge abgeschlossen, so gilt für beide Verträge nur eine einheitliche Rücktrittsfrist, für deren
Berechnung allein der Teilzeitnutzungsvertrag maßgeblich ist.“

**§ 9 TNG 2011** (NOR40126622): Abs 1: „Wenn der Unternehmer dem Verbraucher die in § 5 Abs. 1 genannten Informationen,
einschließlich des nach § 5 Abs. 2 für den jeweiligen Vertrag maßgeblichen Formblatts, nicht oder nicht vollständig in
Papierform oder auf einem anderen dauerhaften Datenträger zur Verfügung gestellt hat, dies aber innerhalb von drei
Monaten ab dem in § 8 Abs. 2 genannten Zeitpunkt nachholt, so beginnt die Rücktrittsfrist erst an dem Tag zu laufen, an
dem der Verbraucher diese Informationen erhält. Nach dem Ablauf von drei Monaten und 14 Tagen ab dem in § 8 Abs. 2
genannten Zeitpunkt kann das Rücktrittsrecht jedoch nicht mehr ausgeübt werden.“ Abs 2: „Wenn der Unternehmer dem
Verbraucher entgegen § 6 Abs. 5 kein ausgefülltes Formblatt für den Rücktritt zur Verfügung gestellt hat, dies aber
innerhalb eines Jahres ab dem in § 8 Abs. 2 genannten Zeitpunkt nachholt, so beginnt die Rücktrittsfrist erst an dem Tag
zu laufen, an dem der Verbraucher dieses Formblatt erhält. Nach dem Ablauf von einem Jahr und 14 Tagen ab dem in § 8
Abs. 2 genannten Zeitpunkt kann das Rücktrittsrecht jedoch nicht mehr ausgeübt werden.“

**§ 10 Abs 1 TNG 2011** (NOR40126623): „Der Rücktritt muss in Papierform oder auf einem dauerhaften Datenträger
mitgeteilt werden. Die Frist ist gewahrt, wenn die Erklärung innerhalb der Rücktrittsfrist abgesendet wird.“

**§ 11 TNG 2011** (NOR40126624): „Tritt der Verbraucher gemäß §§ 8 ff vom Vertrag zurück, so dürfen ihm keine Kosten
auferlegt werden. Wurde vor dem Rücktritt bereits eine Leistung an ihn erbracht, so muss er dafür kein Entgelt
entrichten.“

**§ 13 TNG 2011** (NOR40126626): „Tritt der Verbraucher gemäß §§ 8 ff von einem Teilzeitnutzungs- oder
Nutzungsvergünstigungsvertrag zurück, so gilt der Rücktritt auch für einen von ihm abgeschlossenen Tauschsystemvertrag
oder sonstigen akzessorischen Vertrag.“

**§ 14 TNG 2011** (NOR40126627): „Tritt der Verbraucher gemäß §§ 8 ff von einem in § 1 genannten Vertrag zurück, bei dem
das Entgelt auch nur teilweise durch einen Kredit finanziert wird, der dem Verbraucher vom Unternehmer oder einem
Dritten, der mit dem Unternehmer diesbezüglich in vertraglicher Beziehung oder ständiger Geschäftsverbindung steht,
gewährt wird, so gilt der Rücktritt auch für den Kreditvertrag. Der Kreditgeber hat in diesem Fall Anspruch auf Ersatz
der Zahlungen, die er an öffentliche Stellen entrichtet hat und nicht zurückfordern kann, nicht aber auf sonstige
Entschädigungen oder Zinsen.“

## Rechnung der Fristen (Lesarten)

* **Tageszählung:** Tage sind Tageszahlen nach `Grundlagen.Datum.toTag`. „Binnen 14 Tagen“ ab dem Tag `b` endet am Tag
  `b + 14`: Das folgt aus § 902 Abs 1 ABGB (`NOR12018626`: „Eine durch Vertrag oder Gesetz bestimmte Frist ist
  vorbehaltlich anderer Festsetzung so zu berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt
  wird, in welchen das Ereignis fällt, von dem der Fristenlauf beginnt.“), wenn man § 8 Abs 2 („Die Frist zum Rücktritt
  beginnt 1. mit dem Tag des Abschlusses des Vertrags oder des verbindlichen Vorvertrags“) als Ereignis nimmt, von dem der Fristenlauf beginnt (*Lesart*; ebenso `KSchG/Ruecktritt.lean`).
  `fristende` ist der letzte Tag vor jeder Verschiebung.
* **Absenden vor dem Fristbeginn (Lesart, nicht belegt):** Das TNG sagt nicht, ob ein Rücktritt vor dem Tag nach § 8
  Abs 2 (etwa vor dem Abschluss) „innerhalb der Rücktrittsfrist“ liegt. Das Modell zählt jeden Tag bis zum Fristende
  als `laeuft` (`rechtzeitig` gibt für ein Absenden am 5. Juli 2027 bei Abschluss am 10. Juli 2027 `some true`); anders
  als bei § 3 Abs 1 Satz 2 KSchG (`NOR40204682`: „bis zum Zustandekommen des Vertrags oder danach binnen 14 Tagen“) steht dafür im
  TNG kein Wortlaut. Ein Satz dazu fehlt (Issue-Kandidat im Review zu PR 739).
* **Ende an einem freien Tag (Art 5 EuFrÜb, Karfreitag offen):** Fällt das Ende auf einen Sonntag oder anerkannten Feiertag, tritt nach § 903
  Satz 3 ABGB der nächstfolgende Werktag an seine Stelle (Wortlaut in `ABGB/VerjaehrungHemmung.lean`); der Samstag steht dort nicht. Art 5 des
  Europäischen Übereinkommens über die Berechnung von Fristen (BGBl. Nr. 254/1983, Art 5: `NOR12010626`; Wortlaut mit
  Art 1 Abs 1, der Erklärung und der Notifikation Österreichs in `Grundlagen/Fristende.lean`) verlängert eine Frist, deren letzter Tag auf einen
  Samstag, Sonntag, gesetzlichen Feiertag oder einen Tag fällt, „der wie ein gesetzlicher Feiertag behandelt wird“; als
  Feiertag hat Österreich bei der Ratifikation auch den Karfreitag notifiziert. Das Modell wendet den Wortlaut von Art 1 und Art 5 an (Voreinstellung
  des Zivilrechts, `Grundlagen.Fristende.Regel.zivilrecht`; eine Entscheidung zur Rücktrittsfrist des TNG gibt es nicht): Ein Ende am Samstag, Sonntag
  oder Feiertag nach § 7 Abs 2 ARG rückt auf den nächsten Werktag (`verschobenesEnde`; `sofort_grenze`: Samstag, 24. Juli 2027, rückt auf Montag, den 26. Juli).
  Samstag und Karfreitag nannte früher auch § 1 Abs 1 des
  Bundesgesetzes über die Hemmung des Fristenablaufes durch Samstage und den Karfreitag (BGBl. Nr. 37/1961, Wortlaut in
  `GlBG/Fristen.lean`); dieses ist nach BGBl. I Nr. 100/2011 Art 8 Abs 1 Z 2 und Abs 2 Z 2 mit Ablauf des 31. Dezember
  2011 aufgehoben (so auch `ABGB/VerjaehrungHemmung.lean` und `GlBG/Fristen.lean`). Der Karfreitag ist seit BGBl. I Nr. 22/2019 kein Feiertag nach dem ARG
  (`ARG.Feiertage.karfreitag_kein_feiertag`); ob die Notifikation für ihn noch gilt, ist **offen** (Issue #832, Wertung `Fristkalender.karfreitagNotifiziert`,
  Voreinstellung `offen`). Fällt das Ende auf den Karfreitag, gibt das Modell für ein Absenden nach dem Karfreitag bis zum ersten Werktag danach (Dienstag nach
  Ostern) kein Ergebnis aus (`Stand.offen`, `rechtzeitig` gibt `none`); erst danach ist die Frist abgelaufen (`karfreitag_grenze`, `karfreitag_ende_offen`).
  Ob die Höchstgrenzen des § 9 (drei Monate und 14 Tage, ein Jahr und 14 Tage) ebenso verschoben werden, ist nicht entschieden; das Modell verschiebt auch sie (Annahme).
* **Drei Monate und 14 Tage, ein Jahr und 14 Tage:** erst die Monate (`Grundlagen.Datum.plusMonate`; § 902 Abs 2 ABGB:
  „wenn aber dieser Tag in dem letzten Monat fehlt, auf den letzten Tag dieses Monats“), dann die 14 Tage (*Lesart* der
  Reihenfolge, wie `KSchG.Ruecktritt.LesartReihenfolge.monateZuerst`).
* **Nie nachgeholt:** Holt der Unternehmer die Informationen nicht innerhalb der drei Monate (bzw. das Formblatt nicht
  innerhalb des Jahres) nach, beginnt nach dem Wortlaut keine Frist; das Recht erlischt nach Satz 2 mit dem Ablauf der
  drei Monate und 14 Tage (bzw. des Jahres und 14 Tage). Das Modell setzt dafür den Beginn auf den letzten Tag der
  Nachholfrist; das Ende ist dann genau die Höchstgrenze (`beginnNach_faelle`, `nie_nachgeholt_hoechstgrenze`).
* **Verspätet ist ein Mangel:** Erhält der Verbraucher die Informationen (oder das Rücktrittsformular) erst nach dem
  Zeitpunkt des § 8 Abs 2, behandelt das Modell das als Mangel nach § 9 (`infoMangel`, `formMangel`): Die Frist beginnt
  mit dem Erhalt (Informationen einen Tag nach Abschluss: Ende einen Tag später). *Lesart*: § 9 Abs 1 sagt „nicht oder
  nicht vollständig … zur Verfügung gestellt“; dass die Informationen rechtzeitig vor dem Abschluss kommen müssen,
  steht in § 5 Abs 1, der nicht modelliert ist.
* **Nur für das TNG 2011:** Die Fristen dieses Moduls sind die des TNG 2011; ob es auf einen Vertrag anzuwenden ist,
  sagt `TNG.Begriffe.fassung` (die Funktionen hier prüfen es nicht).
* **Beide Mängel zugleich (offen):** § 9 sagt nicht, was gilt, wenn Informationen **und** Rücktrittsformular fehlen. Die
  Lesart `getrennt` lässt jeden Mangel den Beginn verschieben und jede Höchstgrenze nur für ihren Mangel gelten; die
  Lesart `kumulativ` wendet bei einem Informationsmangel zusätzlich die Höchstgrenze von drei Monaten und 14 Tagen an
  (Satz 2 von Abs 1 steht ohne Einschränkung). Nur wenn beide Mängel vorliegen und das Formblatt erst nach den drei
  Monaten kommt, gehen die Lesarten auseinander; dann gibt das Modell `Fristende.offen` aus
  (`offen_nur_bei_beiden_maengeln`, `zusammentreffen_offen`). Eine Entscheidung dazu fand sich nicht (Abfragen siehe
  `TNG/Begriffe.lean`, Abschnitt Rechtsprechung).

* **Vertragsdokument fehlt (Issue #833):** `Fristlage.dokument` setzt einen Erhalt voraus. Den Stand, solange das
  Dokument nicht ausgehändigt ist, rechnet `TNG/OhneDokument.lean` (zwei Lesarten, ErläutRV 1028 BlgNR XXIV. GP).

## Rechtsprechung

Nicht gefunden: Die Normabfragen zu §§ 8 bis 12 TNG 2011 beim OGH ergaben keine Entscheidung, die Normabfrage „TNG“
(alle Paragraphen, auch §§ 13 und 14) nur zwei Rechtssätze zum TNG 1997, keinen zu diesen Bestimmungen (Abfragen am
11. 12. 2026, siehe Kopf von `TNG/Begriffe.lean`).

Zum Fristende an einem freien Tag (Punkt oben) gibt es keine Entscheidung zum TNG. Allgemein zu Art 5 des Fristenübereinkommens:
OGH 6 Ob 138/18i (31. 8. 2018, Rekursfrist nach dem AußStrG, im Volltext gelesen am 11. 12. 2026) berechnet die Frist
auch nach Art 5, den er als unmittelbar anwendbar und auch für zivilverfahrensrechtliche Fristen geltend bezeichnet (mit
Verweis auf Literatur); ob das Übereinkommen regelungsgleiche nationale Vorschriften verdrängt, lässt er offen (mit
Verweis auf 3 Ob 40/99z). Das stützt, dass Art 5 für Fristen des Zivilrechts in Betracht kommt, entscheidet aber weder
die Rücktrittsfrist des TNG noch den Karfreitag (`ARG.Feiertage.karfreitag_kein_feiertag`). Weitere gelesene Entscheidungen
(5 Ob 147/98y, RS0060996, VwGH 95/18/0786) stehen in `Grundlagen/Fristende.lean`.

## Befunde

* **Vierzehn Tage, wenn alles da ist (`ohne_maengel_14_tage`):** Hat der Verbraucher Informationen und Formblatt
  spätestens bei Fristbeginn, endet die Frist 14 Tage nach dem Fristbeginn (in Kalenderdaten: dem späteren von
  Abschluss und Erhalt des Vertragsdokuments, `Fristlage.beginnDatum`, Beispiel `dokument_spaeter`).
* **Jeder Mangel verlängert, aber begrenzt (`mangel_verlaengert`, `frist_zwischen_14_tagen_und_jahr`):** Für jede
  geordnete Lage (Annahme `Lage.geordnet`: drei Monate nicht vor dem Beginn, ein Jahr nicht vor den drei Monaten) endet
  die Frist in beiden Lesarten frühestens 14 Tage nach dem Beginn und spätestens 14 Tage nach der Grenze des § 9 Abs 2
  (`grenzeFormblatt`, in Kalenderdaten ein Jahr nach dem Beginn, `Fristlage.lage`); liegt ein
  Mangel vor, endet sie (bei mehr als null Tagen Nachholfrist) später als 14 Tage nach dem Beginn.
* **In Kalenderdaten ist jede Lage ab 2000 geordnet (`Fristlage.lage_geordnet`, `Fristlage.lage_abstaende`; Issue #758):**
  Für jede Fristlage, deren Zeitpunkt nach § 8 Abs 2 ein gültiges Datum ab 2000 ist, liegen die drei Monate 89 bis 92
  und das Jahr 365 bis 366 Tage nach dem Beginn (alle vier Schranken erreicht, `lage_abstaende_erreicht`). Die Sätze
  über geordnete Lagen gelten damit für jede solche Fristlage: Die Frist endet in beiden Lesarten frühestens 14 und
  spätestens 380 Tage nach dem Beginn, beide Grenzen erreicht (`Fristlage.frist_grenzen`, `frist_grenzen_erreicht`;
  nach der Rechnung des Modells, vor jeder Verschiebung über freie Tage); ein Mangel verlängert immer
  (`Fristlage.mangel_verlaengert_kalender`); offen bleibt sie nur im Zusammentreffen
  (`Fristlage.offen_nur_bei_beiden_maengeln_kalender`). Der Beginn in Kalenderdaten ist der spätere von Abschluss und Erhalt
  des Dokuments (`Fristlage.beginnDatum_toTag`).
* **Späteres Nachholen verschiebt nie nach vorn, außer in der Lesart `kumulativ` (`spaeteres_nachholen_nie_frueher`,
  `kumulativ_zusatzmangel_verkuerzt`):** Erhält der Verbraucher die Informationen später, endet die Frist nach der Lesart
  `getrennt` nie früher (für alle Tage). Nach der Lesart `kumulativ` kann ein zusätzlicher Informationsmangel die Frist
  verkürzen: mit rechtzeitigen Informationen und spätem Formblatt bis 15. März 2028, ohne Informationen nur bis
  24. Oktober 2027. Das spricht gegen diese Lesart, entscheidet die Frage aber nicht (keine Quelle).
* **Ende an einem freien Tag (`sofort_grenze`, `werktag_grenze`, `freitag_grenze`, `karfreitag_grenze`):** Endet die Frist an einem Samstag, Sonntag
  oder Feiertag nach § 7 Abs 2 ARG, rückt das Ende auf den nächsten Werktag (Art 5 des Fristenübereinkommens, Voreinstellung des Zivilrechts):
  Ein Absenden bis dahin ist rechtzeitig, am Tag danach zu spät; an einem gewöhnlichen Werktag ist der Tag danach verspätet. Endet sie am Karfreitag, ist
  das Ergebnis für die Tage bis zum nächsten Werktag nach Ostern `offen`, solange die Notifikation des Karfreitags offen ist
  (`karfreitag_ende_offen`). Früher gab das Modell auch für ein Ende am Samstag oder Sonntag kein Ergebnis aus.
* **Ob „innerhalb von drei Monaten“ den letzten Tag einschließt, ändert nichts (`nachholen_am_grenztag_gleich`):**
  Nachholen am letzten Tag der drei Monate und gar nicht nachholen ergeben dasselbe Fristende.
* **Offen nur im Zusammentreffen (`offen_nur_bei_beiden_maengeln`):** Das Modell gibt für eine geordnete Lage nur dann
  kein festes Fristende, wenn beide Mängel vorlagen (Informationen und Formblatt fehlten oder kamen verspätet) und das
  Formblatt erst nach der Grenze der drei Monate kam; `zusammentreffen_offen` zeigt, dass der Fall eintritt,
  `zusammentreffen_innerhalb_gleich`, dass er bei einem Formblatt innerhalb der drei Monate ausbleibt.
* **Einheitliche Frist für den Tauschvertrag (`tausch_folgt_teilzeit`):** Wurde der Tauschsystemvertrag gleichzeitig
  angeboten, endet seine Rücktrittsfrist mit der des Teilzeitnutzungsvertrags, auch wenn er später unterschrieben wurde.
* **Rücktritt nimmt Kredit und Nebenverträge mit; beim Vermittlungsvertrag nur den Kredit (`erstreckung_ausgaenge`, `erstreckung_vollstaendig`):** § 13 gilt nur für den
  Rücktritt vom Teilzeitnutzungs- oder Nutzungsvergünstigungsvertrag, § 14 für jeden Vertrag nach § 1 mit verbundenem
  Kredit. Der Kreditgeber erhält nur nicht rückforderbare Zahlungen an öffentliche Stellen (`kreditgeber_keine_zinsen`).

## Nicht modelliert

* Ob die Notifikation des Karfreitags noch gilt (offen, siehe Rechnung der Fristen); Landesfeiertage; Zugang und Beweis der Rücktrittserklärung; Form des Rücktritts
  (§ 10 Abs 1 Satz 1, Abs 2) nur als Feststellung (Parameter von `rechtzeitig`).
* Was „nicht vollständig“ zur Verfügung gestellte Informationen sind (§ 9 Abs 1): Feststellung, eingegeben als Tag des
  vollständigen Erhalts.
* § 6 Abs 4 (Hinweis und gesonderte Unterschrift) hat im Gesetz keine eigene Fristfolge; Verletzung nur über § 18 Abs 1 Z 5
  (`TNG/Zahlung.lean`).
* Rückabwicklung im Einzelnen (Rückgabe von Leistungen, Wertersatz außerhalb von § 11); § 11 Satz 1 (keine Kosten)
  nur als Text, modelliert ist Satz 2 (`entgeltNachRuecktritt`).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 6 Abs 4 und 5, 8 bis 11, 13, 14 TNG 2011: Rücktrittsfrist, Informationsmängel, Ende an freien Tagen offen, Nebenverträge und Kredit | `beginnNach_faelle`, `Fristlage.lage_geordnet`, `Fristlage.frist_grenzen`, `mangel_verlaengert`, `frist_zwischen_14_tagen_und_jahr`, `spaeteres_nachholen_nie_frueher`, `kumulativ_zusatzmangel_verkuerzt`, `offen_nur_bei_beiden_maengeln`, `zusammentreffen_offen`, `sofort_grenze`, `erstreckung_vollstaendig`

namespace AustrianLawLean.TNG.Ruecktritt

open AustrianLawLean.Grundlagen
open AustrianLawLean.TNG.Begriffe

/-! ## Fristbeginn (§ 8 Abs 2) und Nachholen (§ 9) in Tageszahlen -/

/-- § 8 Abs 2: Die Frist beginnt mit dem Tag des Abschlusses (Z 1) oder mit dem späteren Tag, an dem der Verbraucher das
    Vertragsdokument erhält (Z 2). -/
def beginn (abschluss dokument : Nat) : Nat := max abschluss dokument

/-- Beginn der Rücktrittsfrist bei einem Mangel nach § 9 Abs 1 oder Abs 2. `b`: Zeitpunkt nach § 8 Abs 2; `grenze`: letzter
    Tag der Nachholfrist (drei Monate bzw. ein Jahr ab `b`); `erhalt`: Tag, an dem der Verbraucher die vollständigen
    Informationen bzw. das ausgefüllte Rücktrittsformular erhält (`none`: nie). Formel: `max b (min erhalt grenze)`,
    ohne Erhalt `grenze`. Was die Formel in den Fällen des Gesetzes ergibt, zeigt `beginnNach_faelle`. -/
def beginnNach (b grenze : Nat) (erhalt : Option Nat) : Nat :=
  match erhalt with
  | none => grenze
  | some e => max b (min e grenze)

/-- **Äquivalenz zum Wortlaut von § 9 (für `b ≤ grenze`):** (1) Erhalt spätestens bei Fristbeginn (kein Mangel): Beginn
    `b` (§ 8 Abs 2). (2) Nachgeholt innerhalb der Nachholfrist: Beginn am Tag des Erhalts (Satz 1). (3) Später oder nie
    nachgeholt: Beginn `grenze`, also Ende genau an der Höchstgrenze „und 14 Tagen“ (Satz 2; Lesart, siehe Kopf). -/
theorem beginnNach_faelle (b grenze e : Nat) (hbg : b ≤ grenze) :
    (e ≤ b → beginnNach b grenze (some e) = b) ∧
    (b < e → e ≤ grenze → beginnNach b grenze (some e) = e) ∧
    (grenze < e → beginnNach b grenze (some e) = grenze) ∧
    beginnNach b grenze none = grenze := by
  refine ⟨?_, ?_, ?_, rfl⟩ <;> intros <;> simp only [beginnNach] <;> omega

/-- Hilfssatz: Der Beginn nach einem Mangel liegt zwischen `b` und `grenze`. -/
theorem beginnNach_zwischen (b grenze : Nat) (o : Option Nat) (h : b ≤ grenze) :
    b ≤ beginnNach b grenze o ∧ beginnNach b grenze o ≤ grenze := by
  cases o <;> simp only [beginnNach] <;> omega

/-- Eine Rücktrittslage in Tageszahlen (§§ 8, 9). -/
structure Lage where
  /-- Zeitpunkt nach § 8 Abs 2 (siehe `beginn`). -/
  beginn : Nat
  /-- Letzter Tag der drei Monate ab `beginn` (§ 9 Abs 1). -/
  grenzeInfo : Nat
  /-- Letzter Tag des Jahres ab `beginn` (§ 9 Abs 2). -/
  grenzeFormblatt : Nat
  /-- Tag, an dem der Verbraucher die Informationen nach § 5 Abs 1 samt Formblatt vollständig auf Papier oder dauerhaftem
      Datenträger erhält (`none`: nie). -/
  info : Option Nat
  /-- Tag, an dem der Verbraucher das ausgefüllte Rücktrittsformular nach § 6 Abs 5 erhält (`none`: nie). -/
  formblatt : Option Nat
  deriving DecidableEq, Repr

/-- Die Grenzen liegen in der richtigen Reihenfolge (drei Monate vor einem Jahr). -/
def Lage.geordnet (l : Lage) : Prop := l.beginn ≤ l.grenzeInfo ∧ l.grenzeInfo ≤ l.grenzeFormblatt

/-- Lag ein Informationsmangel nach § 9 Abs 1 vor (Informationen nicht spätestens bei Fristbeginn erhalten)? -/
def infoMangel (l : Lage) : Bool :=
  match l.info with
  | none => true
  | some e => decide (l.beginn < e)

/-- Lag ein Mangel nach § 9 Abs 2 vor (Rücktrittsformular nicht spätestens bei Fristbeginn erhalten)? -/
def formMangel (l : Lage) : Bool :=
  match l.formblatt with
  | none => true
  | some e => decide (l.beginn < e)

/-- Lesart `getrennt`: Jeder Mangel verschiebt den Beginn (§ 9 Abs 1 und 2 je Satz 1), die Frist beginnt mit dem
    späteren der beiden Tage; jede Höchstgrenze wirkt nur über ihren eigenen Mangel. Ende = Beginn + 14 (§ 8 Abs 1). -/
def endeGetrennt (l : Lage) : Nat :=
  max (beginnNach l.beginn l.grenzeInfo l.info) (beginnNach l.beginn l.grenzeFormblatt l.formblatt) + 14

/-- Lesart `kumulativ`: wie `endeGetrennt`, bei einem Informationsmangel aber höchstens bis zum Ablauf von drei Monaten
    und 14 Tagen (§ 9 Abs 1 Satz 2 ohne Einschränkung angewandt). -/
def endeKumulativ (l : Lage) : Nat :=
  if infoMangel l then min (endeGetrennt l) (l.grenzeInfo + 14) else endeGetrennt l

/-- Ende der Rücktrittsfrist: ein bestimmter letzter Tag, oder offen zwischen den Lesarten. -/
inductive Fristende where
  /-- Letzter Tag, an dem die Erklärung abgesendet werden kann (§ 10 Abs 1 Satz 2). -/
  | am (tag : Nat)
  /-- Beide Mängel trafen zusammen, und die Lesarten ergeben verschiedene letzte Tage (`kumulativ` vor `getrennt`). -/
  | offen (kumulativ getrennt : Nat)
  deriving DecidableEq, Repr

/-- §§ 8, 9: Ende der Rücktrittsfrist; `offen`, wo die Lesarten auseinandergehen. -/
def fristende (l : Lage) : Fristende :=
  if endeKumulativ l = endeGetrennt l then .am (endeGetrennt l) else .offen (endeKumulativ l) (endeGetrennt l)

open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-- Das Ende der Rücktrittsfrist nach der Verschiebung auf einen Werktag, wenn die Frist am Tag `e` rechnerisch endet: nach Art 5 des
    Europäischen Übereinkommens über die Berechnung von Fristen, der Voreinstellung des Zivilrechts (`Grundlagen.Fristende.Regel.zivilrecht`;
    Samstag, Sonntag, Feiertag nach § 7 Abs 2 ARG, `ARG.Feiertage.istFeiertag`, und der Karfreitag nach der Wertung `w` der Notifikation, siehe
    Kopf). Das Ergebnis ist `Ende.offen`, wenn das Ende davon abhängt und `w` offen ist. -/
def verschobenesEnde (w : Wertung.Wertung) (e : Nat) : Grundlagen.Fristende.Ende :=
  Regel.zivilrecht.ende (argKalender w) e

/-- Stand der Rücktrittsfrist an einem Tag. -/
inductive Stand where
  /-- Die Frist läuft noch (der Tag liegt nicht nach dem Fristende). -/
  | laeuft
  /-- Die Frist ist abgelaufen, auch nach dem spätesten möglichen Ende (nach der Verschiebung von einem freien Tag). -/
  | abgelaufen
  /-- Je nach Lesart des § 9 oder je nachdem, ob der Karfreitag als notifizierter Tag das Ende verschiebt (offene Wertung),
      läuft sie noch oder ist abgelaufen. -/
  | offen
  deriving DecidableEq, Repr

/-- Stand der Rücktrittsfrist am Tag `tag` bei der Wertung `w` zur Notifikation des Karfreitags: bis zum Ende (nach der Verschiebung auf einen
    Werktag, `verschobenesEnde`) `laeuft`, nach dem spätesten möglichen Ende `abgelaufen`, dazwischen `offen`. Gehen die Lesarten des § 9
    auseinander, zählt für `laeuft` das frühere, für `abgelaufen` das spätere Ende. -/
def standMit (w : Wertung.Wertung) (l : Lage) (tag : Nat) : Stand :=
  match fristende l with
  | .am e =>
    match (verschobenesEnde w e).rechtzeitig tag with
    | .ja => .laeuft
    | .nein => .abgelaufen
    | .offen => .offen
  | .offen k g =>
    if tag ≤ (verschobenesEnde w (min k g)).frueh then .laeuft
    else if (verschobenesEnde w (max k g)).spaet < tag then .abgelaufen else .offen

/-- Stand der Rücktrittsfrist am Tag `tag` bei offener Wertung zur Notifikation des Karfreitags (Voreinstellung, Issue #832). -/
def stand (l : Lage) (tag : Nat) : Stand := standMit .offen l tag

/-- § 10 Abs 1: Der Rücktritt ist rechtzeitig, wenn die Erklärung in Papierform oder auf dauerhaftem Datenträger
    (`formGewahrt`) innerhalb der Frist abgesendet wird. `none`: je nach Lesart des § 9 oder weil das Ende auf einen
    freien Tag fällt und die Verschiebung nicht entschieden ist; bei nicht gewahrter Form `some false` (kein Rücktritt
    nach § 10; *Lesart*: § 10 Abs 1 Satz 1 sagt „muss … mitgeteilt werden“ und nennt die Rechtsfolge einer anderen Form
    nicht). Jeder Tag bis zum Fristende zählt als `laeuft`, auch einer vor dem Fristbeginn (siehe Kopf, Abschnitt über das
    Absenden vor dem Fristbeginn). -/
def rechtzeitig (l : Lage) (absendetag : Nat) (formGewahrt : Bool) : Option Bool :=
  if !formGewahrt then some false
  else match stand l absendetag with
    | .laeuft => some true
    | .abgelaufen => some false
    | .offen => none

/-! ## Sätze zur Frist -/

/-- **Befund (§ 8):** Ohne Mangel (Informationen und Rücktrittsformular spätestens bei Fristbeginn erhalten) endet die
    Frist 14 Tage nach dem Beginn. Für alle Lagen. -/
theorem ohne_maengel_14_tage (l : Lage) (i f : Nat) (hi : l.info = some i) (hf : l.formblatt = some f)
    (hib : i ≤ l.beginn) (hfb : f ≤ l.beginn) :
    fristende l = .am (l.beginn + 14) := by
  have hg : endeGetrennt l = l.beginn + 14 := by
    simp only [endeGetrennt, beginnNach, hi, hf]; omega
  have hk : endeKumulativ l = endeGetrennt l := by
    simp only [endeKumulativ, infoMangel, hi]
    simp [Nat.not_lt.mpr hib]
  simp [fristende, hk, hg]

/-- **Satz (§ 9 Abs 1 Satz 1):** Holt der Unternehmer die Informationen am Tag `e` innerhalb der drei Monate nach und war
    das Formblatt rechtzeitig da, endet die Frist am Tag `e + 14`. -/
theorem info_nachgeholt (l : Lage) (e f : Nat) (hi : l.info = some e) (hf : l.formblatt = some f)
    (hbe : l.beginn < e) (heg : e ≤ l.grenzeInfo) (hfb : f ≤ l.beginn) :
    fristende l = .am (e + 14) := by
  have hg : endeGetrennt l = e + 14 := by
    simp only [endeGetrennt, beginnNach, hi, hf]; omega
  have hk : endeKumulativ l = endeGetrennt l := by
    simp only [endeKumulativ, infoMangel, hi, hg]
    simp; omega
  simp [fristende, hk, hg]

/-- **Satz (§ 9 Abs 1 Satz 2):** Kommen die Informationen nie, war das Formblatt aber da, endet das Rücktrittsrecht genau
    mit dem Ablauf von drei Monaten und 14 Tagen. -/
theorem nie_nachgeholt_hoechstgrenze (l : Lage) (f : Nat) (hi : l.info = none) (hf : l.formblatt = some f)
    (hfb : f ≤ l.beginn) (hg : l.beginn ≤ l.grenzeInfo) :
    fristende l = .am (l.grenzeInfo + 14) := by
  have h1 : endeGetrennt l = l.grenzeInfo + 14 := by
    simp only [endeGetrennt, beginnNach, hi, hf]; omega
  have hk : endeKumulativ l = endeGetrennt l := by
    simp only [endeKumulativ, infoMangel, hi, h1]; simp
  simp [fristende, hk, h1]

/-- **Satz (§ 9 Abs 2):** Fehlte nur das Rücktrittsformular und kommt es am Tag `e` innerhalb des Jahres, endet die Frist
    am Tag `e + 14`; kommt es nie, mit dem Ablauf von einem Jahr und 14 Tagen. -/
theorem formblatt_nachgeholt_oder_nie (l : Lage) (i e : Nat) (hi : l.info = some i) (hib : i ≤ l.beginn)
    (hbe : l.beginn < e) (heg : e ≤ l.grenzeFormblatt) (hg : l.beginn ≤ l.grenzeFormblatt) :
    fristende { l with formblatt := some e } = .am (e + 14) ∧
    fristende { l with formblatt := none } = .am (l.grenzeFormblatt + 14) := by
  have hm : infoMangel l = false := by simp [infoMangel, hi]; omega
  constructor
  · have hg' : endeGetrennt { l with formblatt := some e } = e + 14 := by
      simp only [endeGetrennt, beginnNach, hi]; omega
    have hk : endeKumulativ { l with formblatt := some e } = endeGetrennt { l with formblatt := some e } := by
      simp only [endeKumulativ]; simp [infoMangel, hi]; omega
    simp [fristende, hk, hg']
  · have hg' : endeGetrennt { l with formblatt := none } = l.grenzeFormblatt + 14 := by
      simp only [endeGetrennt, beginnNach, hi]; omega
    have hk : endeKumulativ { l with formblatt := none } = endeGetrennt { l with formblatt := none } := by
      simp only [endeKumulativ]; simp [infoMangel, hi]; omega
    simp [fristende, hk, hg']

/-- **Befund (Grenzen der Frist):** Für jede geordnete Lage enden beide Lesarten frühestens 14 Tage nach dem Beginn und
    spätestens ein Jahr und 14 Tage danach; `kumulativ` endet nie nach `getrennt`. -/
theorem frist_zwischen_14_tagen_und_jahr (l : Lage) (h : l.geordnet) :
    l.beginn + 14 ≤ endeKumulativ l ∧ endeKumulativ l ≤ endeGetrennt l ∧
    endeGetrennt l ≤ l.grenzeFormblatt + 14 := by
  obtain ⟨h1, h2⟩ := h
  have a := beginnNach_zwischen l.beginn l.grenzeInfo l.info h1
  have c := beginnNach_zwischen l.beginn l.grenzeFormblatt l.formblatt (Nat.le_trans h1 h2)
  simp only [endeKumulativ, endeGetrennt]
  split <;> omega

/-- **Befund (ein Mangel verlängert):** Für jede geordnete Lage mit mehr als null Tagen Nachholfrist gilt: Fehlten die
    Informationen oder das Rücktrittsformular bei Fristbeginn, endet die Frist in beiden Lesarten später als 14 Tage nach
    dem Beginn. -/
theorem mangel_verlaengert (l : Lage) (h : l.geordnet) (hb : l.beginn < l.grenzeInfo)
    (hm : infoMangel l = true ∨ formMangel l = true) :
    l.beginn + 14 < endeKumulativ l ∧ l.beginn + 14 < endeGetrennt l := by
  obtain ⟨_, h2⟩ := h
  have hi : infoMangel l = true → l.beginn < beginnNach l.beginn l.grenzeInfo l.info := by
    intro hi
    simp only [infoMangel] at hi
    cases hio : l.info with
    | none => simp only [beginnNach]; omega
    | some e => simp [hio] at hi; simp only [beginnNach]; omega
  have hf : formMangel l = true → l.beginn < beginnNach l.beginn l.grenzeFormblatt l.formblatt := by
    intro hf
    simp only [formMangel] at hf
    cases hfo : l.formblatt with
    | none => simp only [beginnNach]; omega
    | some e => simp [hfo] at hf; simp only [beginnNach]; omega
  have hg : l.beginn + 14 < endeGetrennt l := by
    simp only [endeGetrennt]
    rcases hm with hm | hm
    · have := hi hm; omega
    · have := hf hm; omega
  refine ⟨?_, hg⟩
  simp only [endeKumulativ]
  split <;> omega

/-- **Satz (Monotonie):** Kommen die Informationen später, endet die Frist nach der Lesart `getrennt` nie früher, für alle
    Lagen und alle Tage `e ≤ e'`. Nach der Lesart `kumulativ` gilt das, solange schon `e` ein Mangel war (`beginn < e`);
    ohne diese Annahme nicht (`kumulativ_zusatzmangel_verkuerzt`). -/
theorem spaeteres_nachholen_nie_frueher (l : Lage) (e e' : Nat) (hee : e ≤ e') :
    endeGetrennt { l with info := some e } ≤ endeGetrennt { l with info := some e' } ∧
    (l.beginn < e →
      endeKumulativ { l with info := some e } ≤ endeKumulativ { l with info := some e' }) := by
  have hg : endeGetrennt { l with info := some e } ≤ endeGetrennt { l with info := some e' } := by
    simp only [endeGetrennt, beginnNach]; omega
  refine ⟨hg, fun h1 => ?_⟩
  have h2 : l.beginn < e' := by omega
  simp only [endeKumulativ, infoMangel]
  simp [h1, h2]
  omega

/-- **Befund (Grenztag gleichgültig):** Holt der Unternehmer die Informationen am letzten Tag der drei Monate nach oder nie,
    ergibt sich in beiden Lesarten dasselbe Ende. Ob „innerhalb von drei Monaten“ den letzten Tag einschließt, ist für das
    Fristende ohne Bedeutung. -/
theorem nachholen_am_grenztag_gleich (l : Lage) (h : l.beginn < l.grenzeInfo) :
    endeGetrennt { l with info := some l.grenzeInfo } = endeGetrennt { l with info := none } ∧
    endeKumulativ { l with info := some l.grenzeInfo } = endeKumulativ { l with info := none } := by
  have hg : endeGetrennt { l with info := some l.grenzeInfo } = endeGetrennt { l with info := none } := by
    simp only [endeGetrennt, beginnNach]; omega
  refine ⟨hg, ?_⟩
  simp only [endeKumulativ, infoMangel]
  simp [h, hg]

/-- **Satz (offen nur im Zusammentreffen):** Gibt das Modell für eine geordnete Lage kein festes Fristende aus, lagen
    beide Mängel vor (Informationen und Rücktrittsformular fehlten oder kamen nach dem Fristbeginn), und der Beginn nach
    § 9 Abs 2 liegt nach der Grenze der drei Monate (das Formblatt kam erst danach oder nie). -/
theorem offen_nur_bei_beiden_maengeln (l : Lage) (h : l.geordnet) (k g : Nat) (ho : fristende l = .offen k g) :
    infoMangel l = true ∧ formMangel l = true ∧
    l.grenzeInfo < beginnNach l.beginn l.grenzeFormblatt l.formblatt := by
  have hdrei : infoMangel l = true → endeKumulativ l ≠ endeGetrennt l →
      l.grenzeInfo < beginnNach l.beginn l.grenzeFormblatt l.formblatt := by
    intro hi hne
    have a := beginnNach_zwischen l.beginn l.grenzeInfo l.info h.1
    simp only [endeKumulativ, hi, endeGetrennt, ite_true] at hne
    omega
  have hne0 : endeKumulativ l ≠ endeGetrennt l := by
    intro heq; simp [fristende, heq] at ho
  refine (fun hz : infoMangel l = true ∧ formMangel l = true => ⟨hz.1, hz.2, hdrei hz.1 hne0⟩) ?_
  obtain ⟨h1, h2⟩ := h
  have hne : endeKumulativ l ≠ endeGetrennt l := by
    intro heq; simp [fristende, heq] at ho
  have hi : infoMangel l = true := by
    cases hm : infoMangel l
    · exact absurd (by simp [endeKumulativ, hm]) hne
    · rfl
  refine ⟨hi, ?_⟩
  cases hf : formMangel l
  · exfalso; apply hne
    have a := beginnNach_zwischen l.beginn l.grenzeInfo l.info h1
    have hb : beginnNach l.beginn l.grenzeFormblatt l.formblatt = l.beginn := by
      simp only [formMangel] at hf
      cases hfo : l.formblatt with
      | none => simp [hfo] at hf
      | some f => simp [hfo] at hf; simp only [beginnNach]; omega
    simp only [endeKumulativ, hi, endeGetrennt, hb]
    simp; omega
  · rfl

/-! ## Kalenderdaten -/

/-- Eine Rücktrittslage in Kalenderdaten (§§ 8, 9). -/
structure Fristlage where
  /-- § 8 Abs 2 Z 1: Tag des Abschlusses des Vertrags oder verbindlichen Vorvertrags. -/
  abschluss : Datum
  /-- § 8 Abs 2 Z 2: Tag, an dem der Verbraucher das Vertragsdokument erhält. -/
  dokument : Datum
  /-- § 9 Abs 1: Tag des vollständigen Erhalts der Informationen samt Formblatt (`none`: nie). -/
  informationen : Option Datum
  /-- § 9 Abs 2: Tag des Erhalts des ausgefüllten Rücktrittsformulars (`none`: nie). -/
  ruecktrittsformular : Option Datum
  deriving DecidableEq, Repr

/-- Der Zeitpunkt nach § 8 Abs 2 als Datum: der Abschluss, oder der spätere Erhalt des Dokuments. -/
def Fristlage.beginnDatum (f : Fristlage) : Datum :=
  if f.abschluss.toTag < f.dokument.toTag then f.dokument else f.abschluss

/-- Die Lage in Tageszahlen: drei Monate und ein Jahr ab dem Zeitpunkt nach § 8 Abs 2 mit `plusMonate` (Lesart siehe
    Kopf). -/
def Fristlage.lage (f : Fristlage) : Lage :=
  { beginn := f.beginnDatum.toTag
    grenzeInfo := (Datum.plusMonate f.beginnDatum 3).toTag
    grenzeFormblatt := (Datum.plusMonate f.beginnDatum 12).toTag
    info := f.informationen.map Datum.toTag
    formblatt := f.ruecktrittsformular.map Datum.toTag }

/-- Tageszahl eines Datums (Kurzform für die Beispiele). -/
def tag (j m t : Nat) : Nat := Datum.toTag ⟨j, m, t⟩

/-- Beispiel: Vertrag am 10. Juli 2027 auf einer Verkaufsveranstaltung, Dokument und Informationen sofort. -/
def sofort : Fristlage :=
  { abschluss := ⟨2027, 7, 10⟩, dokument := ⟨2027, 7, 10⟩, informationen := some ⟨2027, 7, 10⟩,
    ruecktrittsformular := some ⟨2027, 7, 10⟩ }

/-- **Grenze an einem Samstag (§ 8 Abs 1, § 10 Abs 1; Gegenbeispiele auf beiden Seiten):** Abschluss am 10. Juli 2027: Die Frist endet rechnerisch am
    Samstag, 24. Juli. Nach Art 5 des Fristenübereinkommens (Voreinstellung des Zivilrechts, `verschobenesEnde`) rückt das Ende auf Montag, den 26. Juli
    (das Ergebnis steht fest, auch bei offener Notifikation des Karfreitags): Absenden am 24., 25. und 26. Juli ist rechtzeitig, am Dienstag, 27. Juli zu spät.
    Vor der Prüfung des Samstags (Stand vor Paket G) waren der 25. und 26. Juli `none`. -/
theorem sofort_grenze :
    fristende sofort.lage = .am (tag 2027 7 24) ∧ AVG.Fristen.wtNr (tag 2027 7 24) = 5 ∧
    verschobenesEnde .offen (tag 2027 7 24) = .am (tag 2027 7 26) ∧
    rechtzeitig sofort.lage (tag 2027 7 24) true = some true ∧
    rechtzeitig sofort.lage (tag 2027 7 25) true = some true ∧
    rechtzeitig sofort.lage (tag 2027 7 26) true = some true ∧
    rechtzeitig sofort.lage (tag 2027 7 27) true = some false := by decide

/-- § 8 Abs 2 Z 2: Kommt das Vertragsdokument erst am 20. Juli, beginnt die Frist erst dann (Ende 3. August). -/
theorem dokument_spaeter :
    fristende { sofort with dokument := ⟨2027, 7, 20⟩ }.lage = .am (tag 2027 8 3) := by decide

/-- **Grenze beidseitig an einem Werktag (§ 8 Abs 1, § 10 Abs 1):** Die Frist ab dem 20. Juli endet am Dienstag,
    3. August 2027, keinem freien Tag: Absenden am 3. August rechtzeitig, am 4. August zu spät. -/
theorem werktag_grenze :
    verschobenesEnde .offen (tag 2027 8 3) = .am (tag 2027 8 3) ∧
    rechtzeitig { sofort with dokument := ⟨2027, 7, 20⟩ }.lage (tag 2027 8 3) true = some true ∧
    rechtzeitig { sofort with dokument := ⟨2027, 7, 20⟩ }.lage (tag 2027 8 4) true = some false := by decide

/-- Beispiel: Vertrag am Freitag, 9. Juli 2027, Dokument, Informationen und Rücktrittsformular sofort. -/
def freitagVertrag : Fristlage :=
  { abschluss := ⟨2027, 7, 9⟩, dokument := ⟨2027, 7, 9⟩, informationen := some ⟨2027, 7, 9⟩,
    ruecktrittsformular := some ⟨2027, 7, 9⟩ }

/-- **Grenze an einem Freitag (§ 8 Abs 1, § 10 Abs 1):** Abschluss am Freitag, 9. Juli 2027 mit allen Unterlagen: Die Frist
    endet am Freitag, 23. Juli, der kein freier Tag ist (`Regel.frei`): Absenden am 23. Juli ist rechtzeitig, am
    Samstag, 24. Juli zu spät (anders als bei einem Ende an einem Samstag, `sofort_grenze`). -/
theorem freitag_grenze :
    fristende freitagVertrag.lage = .am (tag 2027 7 23) ∧ AVG.Fristen.wtNr (tag 2027 7 23) = 4 ∧
    Regel.art5.frei (argKalender .offen) true (tag 2027 7 23) = false ∧
    rechtzeitig freitagVertrag.lage (tag 2027 7 23) true = some true ∧
    rechtzeitig freitagVertrag.lage (tag 2027 7 24) true = some false := by decide

/-- Karfreitag bis Ostermontag (2027: 26. bis 29. März): Ein Ende am Karfreitag, 26. März, bleibt dort, wenn der Karfreitag nicht mehr als notifizierter Tag gilt,
    und rückt auf Dienstag, den 30. März, wenn er gilt; ist das offen, ist das Ende `Ende.offen` (26. oder 30. März). -/
theorem karfreitag_ende_offen :
    verschobenesEnde .offen (tag 2027 3 26) = .offen (tag 2027 3 26) (tag 2027 3 30) ∧
    verschobenesEnde .ja (tag 2027 3 26) = .am (tag 2027 3 30) ∧
    verschobenesEnde .nein (tag 2027 3 26) = .am (tag 2027 3 26) := by decide

/-- Beispiel: Vertrag am Freitag, 12. März 2027, alle Unterlagen sofort: Die Frist endet am Karfreitag, 26. März 2027. -/
def karfreitagVertrag : Fristlage :=
  { abschluss := ⟨2027, 3, 12⟩, dokument := ⟨2027, 3, 12⟩, informationen := some ⟨2027, 3, 12⟩,
    ruecktrittsformular := some ⟨2027, 3, 12⟩ }

/-- **Karfreitag als Fristende (Issue #832; Gegenbeispiele auf beiden Seiten):** Bei offener Notifikation ist ein Absenden am Karfreitag, 26. März,
    rechtzeitig, am Samstag, 27. März bis Dienstag, 30. März `none` (je nachdem, ob der Karfreitag als notifizierter Tag verschiebt), am Mittwoch,
    31. März zu spät. Gilt die Notifikation (`.ja`), ist das Absenden bis 30. März rechtzeitig; gilt sie nicht (`.nein`), schon am 27. März zu spät. -/
theorem karfreitag_grenze :
    fristende karfreitagVertrag.lage = .am (tag 2027 3 26) ∧
    rechtzeitig karfreitagVertrag.lage (tag 2027 3 26) true = some true ∧
    rechtzeitig karfreitagVertrag.lage (tag 2027 3 27) true = none ∧
    rechtzeitig karfreitagVertrag.lage (tag 2027 3 30) true = none ∧
    rechtzeitig karfreitagVertrag.lage (tag 2027 3 31) true = some false ∧
    standMit .ja karfreitagVertrag.lage (tag 2027 3 30) = .laeuft ∧
    standMit .ja karfreitagVertrag.lage (tag 2027 3 31) = .abgelaufen ∧
    standMit .nein karfreitagVertrag.lage (tag 2027 3 26) = .laeuft ∧
    standMit .nein karfreitagVertrag.lage (tag 2027 3 27) = .abgelaufen := by decide

/-- Beispiel: Weder Informationen noch Rücktrittsformular erhalten, Vertrag am Tag `a`; dann gehen die Lesarten des § 9 auseinander (`Fristende.offen`). -/
def beideMaengel (a : Grundlagen.Datum) : Fristlage :=
  { abschluss := a, dokument := a, informationen := none, ruecktrittsformular := none }

/-- **Lesarten des § 9 und Verschiebung (`standMit`, Zweig `Fristende.offen`; Gegenbeispiele auf beiden Seiten):** Bei einem Vertrag am 9. Juli 2027 endet die Frist nach
    der kumulativen Lesart am Samstag, 23. Oktober 2027 (rückt auf Montag, 25. Oktober), nach der getrennten am Sonntag, 23. Juli 2028 (rückt auf Montag, 24. Juli): Bis 25. Oktober
    `laeuft` sie, am 26. Oktober bis 24. Juli 2028 `offen`, am 25. Juli 2028 `abgelaufen`. Bei einem Vertrag am 31. Dezember 2027 endet sie kumulativ am Karfreitag, 14. April 2028:
    bis dahin `laeuft` sie, danach (auch am Samstag, 15. und am Dienstag, 18. April) bleibt es `offen`; getrennt am Sonntag, 14. Jänner 2029 (rückt auf Montag, 15. Jänner):
    am 15. Jänner `offen`, am 16. Jänner `abgelaufen`. Bei einem Vertrag am 16. März 2028 endet sie getrennt am Karfreitag, 30. März 2029: Am 31. März und am Dienstag,
    3. April 2029 ist es `offen`, am 4. April `abgelaufen`. -/
theorem lesarten_mit_kalender :
    fristende (beideMaengel ⟨2027, 7, 9⟩).lage = .offen (tag 2027 10 23) (tag 2028 7 23) ∧
    stand (beideMaengel ⟨2027, 7, 9⟩).lage (tag 2027 10 23) = .laeuft ∧
    stand (beideMaengel ⟨2027, 7, 9⟩).lage (tag 2027 10 25) = .laeuft ∧
    stand (beideMaengel ⟨2027, 7, 9⟩).lage (tag 2027 10 26) = .offen ∧
    stand (beideMaengel ⟨2027, 7, 9⟩).lage (tag 2028 7 24) = .offen ∧
    stand (beideMaengel ⟨2027, 7, 9⟩).lage (tag 2028 7 25) = .abgelaufen ∧
    fristende (beideMaengel ⟨2027, 12, 31⟩).lage = .offen (tag 2028 4 14) (tag 2029 1 14) ∧
    stand (beideMaengel ⟨2027, 12, 31⟩).lage (tag 2028 4 14) = .laeuft ∧
    stand (beideMaengel ⟨2027, 12, 31⟩).lage (tag 2028 4 15) = .offen ∧
    stand (beideMaengel ⟨2027, 12, 31⟩).lage (tag 2028 4 18) = .offen ∧
    stand (beideMaengel ⟨2027, 12, 31⟩).lage (tag 2029 1 15) = .offen ∧
    stand (beideMaengel ⟨2027, 12, 31⟩).lage (tag 2029 1 16) = .abgelaufen ∧
    fristende (beideMaengel ⟨2028, 3, 16⟩).lage = .offen (tag 2028 6 30) (tag 2029 3 30) ∧
    stand (beideMaengel ⟨2028, 3, 16⟩).lage (tag 2028 6 30) = .laeuft ∧
    stand (beideMaengel ⟨2028, 3, 16⟩).lage (tag 2029 3 31) = .offen ∧
    stand (beideMaengel ⟨2028, 3, 16⟩).lage (tag 2029 4 3) = .offen ∧
    stand (beideMaengel ⟨2028, 3, 16⟩).lage (tag 2029 4 4) = .abgelaufen := by decide

/-- § 9 Abs 1, Grenzen: Informationen nie erhalten, Rücktritt bis Sonntag, 24. Oktober 2027 (drei Monate bis
    10. Oktober, dazu 14 Tage), nach Art 5 bis Montag, 25. Oktober; am 26. Oktober zu spät. Nachgeholt am 1. September: Ende
    15. September. -/
theorem info_beispiele :
    fristende { sofort with informationen := none }.lage = .am (tag 2027 10 24) ∧
    rechtzeitig { sofort with informationen := none }.lage (tag 2027 10 24) true = some true ∧
    rechtzeitig { sofort with informationen := none }.lage (tag 2027 10 25) true = some true ∧
    rechtzeitig { sofort with informationen := none }.lage (tag 2027 10 26) true = some false ∧
    fristende { sofort with informationen := some ⟨2027, 9, 1⟩ }.lage = .am (tag 2027 9 15) := by decide

/-- § 9 Abs 2, Grenzen beidseitig: Rücktrittsformular nie erhalten, Rücktritt bis 24. Juli 2028, am 25. Juli nicht mehr. -/
theorem formblatt_beispiele :
    fristende { sofort with ruecktrittsformular := none }.lage = .am (tag 2028 7 24) ∧
    rechtzeitig { sofort with ruecktrittsformular := none }.lage (tag 2028 7 24) true = some true ∧
    rechtzeitig { sofort with ruecktrittsformular := none }.lage (tag 2028 7 25) true = some false := by decide

/-- **Befund (Zusammentreffen offen):** Fehlen Informationen und Rücktrittsformular, und kommt das Formblatt am 1. März
    2028, endet die Frist nach der Lesart `kumulativ` am 24. Oktober 2027, nach `getrennt` am 15. März 2028. Ein Rücktritt
    am 1. Dezember 2027 ist dann offen; am 1. Oktober 2027 nach beiden Lesarten rechtzeitig. -/
theorem zusammentreffen_offen :
    fristende { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage =
      .offen (tag 2027 10 24) (tag 2028 3 15) ∧
    rechtzeitig { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage
      (tag 2027 12 1) true = none ∧
    rechtzeitig { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage
      (tag 2027 10 1) true = some true := by decide

/-- **Befund (Lesart `kumulativ` nicht monoton):** Kommt das Rücktrittsformular erst am 1. März 2028, endet die Frist mit
    rechtzeitig erteilten Informationen am 15. März 2028 (beide Lesarten). Fehlen zusätzlich die Informationen, endet sie
    nach `kumulativ` schon am 24. Oktober 2027: Ein weiterer Mangel des Unternehmers verkürzt nach dieser Lesart die
    Frist des Verbrauchers. Nach `getrennt` bleibt es beim 15. März 2028. -/
theorem kumulativ_zusatzmangel_verkuerzt :
    endeKumulativ { sofort with ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage = tag 2028 3 15 ∧
    endeKumulativ { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage =
      tag 2027 10 24 ∧
    endeGetrennt { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage =
      tag 2028 3 15 := by decide

/-- Beide Mängel, aber beides innerhalb der drei Monate nachgeholt: die Lesarten stimmen überein (Ende 14 Tage nach dem
    späteren Erhalt, hier dem Formblatt am 20. September 2027). -/
theorem zusammentreffen_innerhalb_gleich :
    fristende { sofort with informationen := some ⟨2027, 8, 1⟩, ruecktrittsformular := some ⟨2027, 9, 20⟩ }.lage =
      .am (tag 2027 10 4) := by decide

/-- § 10 Abs 1 Satz 1: Ein bloß mündlicher Rücktritt wahrt die Form nicht. -/
theorem muendlich_nicht : rechtzeitig sofort.lage (tag 2027 7 12) false = some false := by decide

/-! ## Einheitliche Frist für den Tauschsystemvertrag (§ 8 Abs 3) -/

/-- § 8 Abs 3: Für einen gleichzeitig mit dem Teilzeitnutzungsvertrag angebotenen Tauschsystemvertrag ist allein der
    Teilzeitnutzungsvertrag maßgeblich; sonst hat der Tauschsystemvertrag seine eigene Frist. -/
def lageTausch (teilzeit tausch : Fristlage) (gleichzeitigAngeboten : Bool) : Fristlage :=
  if gleichzeitigAngeboten then teilzeit else tausch

/-- **Satz (§ 8 Abs 3):** Bei gleichzeitigem Angebot endet die Frist für den Tauschsystemvertrag immer mit der des
    Teilzeitnutzungsvertrags (*ausgewiesen*: folgt unmittelbar aus `lageTausch`). Am Beispiel: Tauschvertrag erst am
    15. Juli unterschrieben, Ende trotzdem 24. Juli; ohne gleichzeitiges Angebot 29. Juli. -/
theorem tausch_folgt_teilzeit (tz ts : Fristlage) :
    fristende (lageTausch tz ts true).lage = fristende tz.lage ∧
    fristende (lageTausch sofort { sofort with abschluss := ⟨2027, 7, 15⟩, dokument := ⟨2027, 7, 15⟩ } true).lage =
      .am (tag 2027 7 24) ∧
    fristende (lageTausch sofort { sofort with abschluss := ⟨2027, 7, 15⟩, dokument := ⟨2027, 7, 15⟩ } false).lage =
      .am (tag 2027 7 29) := by
  refine ⟨rfl, ?_, ?_⟩ <;> decide

/-! ## Folgen des Rücktritts (§§ 11, 13, 14) -/

/-- § 11 Satz 2: Entgelt für vor dem Rücktritt erbrachte Leistungen nach einem Rücktritt gemäß §§ 8 ff: null, gleich welchen
    Wert die Leistung hatte (*ausgewiesen*). -/
def entgeltNachRuecktritt (_wertErbrachterLeistungenCent : Nat) : Nat := 0

/-- *Ausgewiesen:* § 11 Satz 2, Entfaltung der Definition. -/
theorem kein_entgelt_nach_ruecktritt (w : Nat) : entgeltNachRuecktritt w = 0 := rfl

/-- Ein Vertrag neben dem Hauptvertrag (§§ 13, 14). -/
inductive Nebenvertrag where
  /-- § 13: Tauschsystemvertrag. -/
  | tauschsystem
  /-- § 13 mit § 2 Abs 1 Z 6: sonstiger akzessorischer Vertrag. -/
  | akzessorisch
  /-- § 14: Kreditvertrag, der das Entgelt ganz oder teilweise finanziert. `verbunden`: gewährt vom Unternehmer oder einem
      Dritten in vertraglicher Beziehung oder ständiger Geschäftsverbindung mit ihm. -/
  | kredit (verbunden : Bool)
  deriving DecidableEq, Repr

/-- §§ 13, 14: Ordnet das TNG an, dass der Rücktritt vom Hauptvertrag `haupt` auch für den Nebenvertrag gilt? `false`
    heißt nur: das TNG ordnet es nicht an; ob der Nebenvertrag aus anderen Gründen fällt, ist nicht modelliert. -/
def erstreckungAngeordnet (haupt : Vertragsart) : Nebenvertrag → Bool
  | .tauschsystem | .akzessorisch => haupt == .teilzeitnutzung || haupt == .nutzungsverguenstigung
  | .kredit verbunden => verbunden

/-- **Befund (§§ 13, 14):** Der Rücktritt vom Teilzeitnutzungsvertrag erfasst Tauschsystemvertrag und verbundenen Kredit;
    der Rücktritt von einem Vermittlungsvertrag erfasst nach § 13 keinen akzessorischen Vertrag, nach § 14 aber einen
    verbundenen Kredit; ein Kredit einer Bank ohne Verbindung zum Unternehmer ist nicht erfasst. -/
theorem erstreckung_ausgaenge :
    erstreckungAngeordnet .teilzeitnutzung .tauschsystem = true ∧
    erstreckungAngeordnet .nutzungsverguenstigung .akzessorisch = true ∧
    erstreckungAngeordnet .vermittlung .akzessorisch = false ∧
    erstreckungAngeordnet .tauschsystem .tauschsystem = false ∧
    erstreckungAngeordnet .vermittlung (.kredit true) = true ∧
    erstreckungAngeordnet .teilzeitnutzung (.kredit false) = false := by decide

/-- **Satz (§§ 13, 14), für alle Vertragsarten:** Tauschsystem- und sonstige akzessorische Verträge fallen genau dann
    mit, wenn vom Teilzeitnutzungs- oder Nutzungsvergünstigungsvertrag zurückgetreten wird; ein Kredit genau dann, wenn
    er verbunden ist, gleich bei welcher Vertragsart. -/
theorem erstreckung_vollstaendig (haupt : Vertragsart) (verbunden : Bool) :
    (erstreckungAngeordnet haupt .tauschsystem = true ↔
      (haupt = .teilzeitnutzung ∨ haupt = .nutzungsverguenstigung)) ∧
    (erstreckungAngeordnet haupt .akzessorisch = true ↔
      (haupt = .teilzeitnutzung ∨ haupt = .nutzungsverguenstigung)) ∧
    erstreckungAngeordnet haupt (.kredit verbunden) = verbunden := by
  cases haupt <;> cases verbunden <;> decide

/-- § 14 Satz 2: Ersatz an den Kreditgeber nach dem Rücktritt: nur Zahlungen an öffentliche Stellen, die er nicht
    zurückfordern kann; keine Zinsen und keine sonstigen Entschädigungen. Der erste Parameter ist schon dieser Betrag:
    Welche Zahlungen nicht rückforderbar sind, entscheidet der Aufrufer (Feststellung). -/
def ersatzKreditgeber (oeffentlicheAbgabenCent _zinsenCent _entschaedigungCent : Nat) : Nat := oeffentlicheAbgabenCent

/-- **Satz (§ 14 Satz 2):** Der Ersatz hängt weder von den vereinbarten Zinsen noch von einer Entschädigung ab
    (*ausgewiesen*: folgt aus der Definition); Beispiel: 120 € Gebühren, 900 € Zinsen, 300 € Bearbeitungsentgelt: 120 €. -/
theorem kreditgeber_keine_zinsen (a z z' s s' : Nat) :
    ersatzKreditgeber a z s = ersatzKreditgeber a z' s' ∧ ersatzKreditgeber 12000 90000 30000 = 12000 :=
  ⟨rfl, rfl⟩

/-! ## Kalenderdaten: die Sätze zur Frist für jede Fristlage (Issue #758) -/

/-- **Satz (§ 8 Abs 2):** Die Tageszahl von `Fristlage.beginnDatum` ist `beginn` der Tageszahlen von Abschluss und
    Erhalt des Vertragsdokuments, also der spätere der beiden Tage. Für jede Fristlage, ohne Annahme über die Daten. -/
theorem Fristlage.beginnDatum_toTag (f : Fristlage) :
    f.beginnDatum.toTag = beginn f.abschluss.toTag f.dokument.toTag := by
  simp only [Fristlage.beginnDatum, beginn]
  split <;> omega

/-- Hilfssatz: Sind Abschluss und Erhalt des Vertragsdokuments gültige Daten ab 2000, so auch `Fristlage.beginnDatum`
    (es ist einer der beiden Tage). -/
theorem Fristlage.beginnDatum_gueltig (f : Fristlage) (ha : f.abschluss.gueltig = true)
    (hd : f.dokument.gueltig = true) (ha2000 : 2000 ≤ f.abschluss.jahr) (hd2000 : 2000 ≤ f.dokument.jahr) :
    f.beginnDatum.gueltig = true ∧ 2000 ≤ f.beginnDatum.jahr := by
  simp only [Fristlage.beginnDatum]
  split
  · exact ⟨hd, hd2000⟩
  · exact ⟨ha, ha2000⟩

/-- **Satz (§ 9 Abs 1 und 2, Längen der Nachholfristen):** Für jede Fristlage, deren Zeitpunkt nach § 8 Abs 2 ein
    gültiges Datum ab 2000 ist, liegt der letzte Tag der drei Monate (`grenzeInfo`) 89 bis 92 Tage und der letzte Tag
    des Jahres (`grenzeFormblatt`) 365 bis 366 Tage nach dem Beginn (Monatsrechnung mit der Klemmregel des § 902 Abs 2
    ABGB, `Grundlagen.Datum.monate_laenge`; vor jeder Verschiebung über freie Tage). Alle vier Schranken werden erreicht
    (Beispiel `lage_abstaende_erreicht`). -/
theorem Fristlage.lage_abstaende (f : Fristlage) (hd : f.beginnDatum.gueltig = true)
    (h2000 : 2000 ≤ f.beginnDatum.jahr) :
    f.lage.beginn + 89 ≤ f.lage.grenzeInfo ∧ f.lage.grenzeInfo ≤ f.lage.beginn + 92 ∧
    f.lage.beginn + 365 ≤ f.lage.grenzeFormblatt ∧ f.lage.grenzeFormblatt ≤ f.lage.beginn + 366 := by
  have h3 := Datum.monate_laenge f.beginnDatum 3 hd h2000
  have h12 := Datum.monate_laenge f.beginnDatum 12 hd h2000
  have u3 : Datum.monateUntergrenze 3 = 89 := by decide
  have o3 : Datum.monateObergrenze 3 = 92 := by decide
  have u12 : Datum.monateUntergrenze 12 = 365 := by decide
  have o12 : Datum.monateObergrenze 12 = 366 := by decide
  rw [u3, o3] at h3
  rw [u12, o12] at h12
  simp only [Fristlage.lage]
  omega

/-- Die vier Schranken von `Fristlage.lage_abstaende` werden erreicht: Beginn 31. Jänner 2027 (drei Monate bis
    30. April: 89 Tage), 1. März 2027 (bis 1. Juni: 92 Tage; ein Jahr bis 1. März 2028 über den 29. Februar 2028:
    366 Tage), 1. Jänner 2027 (ein Jahr: 365 Tage). -/
theorem lage_abstaende_erreicht :
    ({ sofort with abschluss := ⟨2027, 1, 31⟩, dokument := ⟨2027, 1, 31⟩ } : Fristlage).lage.grenzeInfo =
      tag 2027 1 31 + 89 ∧
    ({ sofort with abschluss := ⟨2027, 3, 1⟩, dokument := ⟨2027, 3, 1⟩ } : Fristlage).lage.grenzeInfo =
      tag 2027 3 1 + 92 ∧
    ({ sofort with abschluss := ⟨2027, 1, 1⟩, dokument := ⟨2027, 1, 1⟩ } : Fristlage).lage.grenzeFormblatt =
      tag 2027 1 1 + 365 ∧
    ({ sofort with abschluss := ⟨2027, 3, 1⟩, dokument := ⟨2027, 3, 1⟩ } : Fristlage).lage.grenzeFormblatt =
      tag 2027 3 1 + 366 := by decide

/-- **Satz (Issue #758):** Für jede Fristlage, deren Zeitpunkt nach § 8 Abs 2 ein gültiges Datum ab 2000 ist, ist die
    Lage in Tageszahlen geordnet (`Lage.geordnet`: drei Monate nicht vor dem Beginn, ein Jahr nicht vor den drei
    Monaten). Damit gelten die Sätze, die `Lage.geordnet` annehmen, für jede solche Fristlage, nicht nur für Beispiele
    (`Fristlage.frist_grenzen`, `Fristlage.mangel_verlaengert_kalender`, `Fristlage.offen_nur_bei_beiden_maengeln_kalender`). -/
theorem Fristlage.lage_geordnet (f : Fristlage) (hd : f.beginnDatum.gueltig = true)
    (h2000 : 2000 ≤ f.beginnDatum.jahr) : f.lage.geordnet := by
  have h := Fristlage.lage_abstaende f hd h2000
  unfold Lage.geordnet
  omega

/-- **Befund (Grenzen der Frist in Kalendertagen):** Für jede Fristlage, deren Zeitpunkt nach § 8 Abs 2 ein gültiges
    Datum ab 2000 ist, endet die Rücktrittsfrist in beiden Lesarten des § 9 frühestens 14 und spätestens 380 Tage nach
    dem Beginn (ein Jahr von höchstens 366 Tagen und 14 Tage, § 9 Abs 2 Satz 2; nach der Rechnung des Modells, Lesarten
    im Kopf, vor jeder Verschiebung über freie Tage); `kumulativ` endet nie nach `getrennt`. Beide Grenzen werden
    erreicht: 14 Tage ohne Mangel (`sofort_grenze`), 380 Tage ohne Rücktrittsformular bei einem Jahr mit dem
    29. Februar (`frist_grenzen_erreicht`). -/
theorem Fristlage.frist_grenzen (f : Fristlage) (hd : f.beginnDatum.gueltig = true)
    (h2000 : 2000 ≤ f.beginnDatum.jahr) :
    f.lage.beginn + 14 ≤ endeKumulativ f.lage ∧ endeKumulativ f.lage ≤ endeGetrennt f.lage ∧
    endeGetrennt f.lage ≤ f.lage.beginn + 380 := by
  have h := frist_zwischen_14_tagen_und_jahr f.lage (Fristlage.lage_geordnet f hd h2000)
  have a := Fristlage.lage_abstaende f hd h2000
  omega

/-- Beide Grenzen von `Fristlage.frist_grenzen` werden erreicht: Abschluss am 10. Juli 2027 mit allen Unterlagen: Ende
    nach 14 Tagen (24. Juli 2027); ohne Rücktrittsformular: Ende nach 380 Tagen (24. Juli 2028, das Jahr bis
    10. Juli 2028 enthält den 29. Februar 2028). -/
theorem frist_grenzen_erreicht :
    endeGetrennt sofort.lage = sofort.lage.beginn + 14 ∧
    endeKumulativ sofort.lage = sofort.lage.beginn + 14 ∧
    endeGetrennt { sofort with ruecktrittsformular := none }.lage =
      ({ sofort with ruecktrittsformular := none } : Fristlage).lage.beginn + 380 ∧
    endeGetrennt { sofort with ruecktrittsformular := none }.lage = tag 2028 7 24 := by decide

/-- Die Zahlen aus `Fristlage.lage_abstaende` und `Fristlage.frist_grenzen` einzeln, so wie Prosa und Frage sie nennen
    (89 und 92 Tage für die drei Monate, 365 und 366 für das Jahr, 14 bis 380 Tage für das Ende): Der Beweis dieser
    Sätze trägt auch eine gelockerte Schranke (etwa 88 statt 89), die Prosa und `lage_abstaende_erreicht` nicht mehr
    träfe; dieses Beispiel bricht dann. Die scharfe Seite (eine Schranke enger als nötig) bricht schon der Beweis. -/
example (f : Fristlage) (hd : f.beginnDatum.gueltig = true) (h2000 : 2000 ≤ f.beginnDatum.jahr) :
    (f.lage.beginn + 89 ≤ f.lage.grenzeInfo ∧ f.lage.grenzeInfo ≤ f.lage.beginn + 92 ∧
      f.lage.beginn + 365 ≤ f.lage.grenzeFormblatt ∧ f.lage.grenzeFormblatt ≤ f.lage.beginn + 366) ∧
    (f.lage.beginn + 14 ≤ endeKumulativ f.lage ∧ endeKumulativ f.lage ≤ endeGetrennt f.lage ∧
      endeGetrennt f.lage ≤ f.lage.beginn + 380) :=
  ⟨Fristlage.lage_abstaende f hd h2000, Fristlage.frist_grenzen f hd h2000⟩

/-- **Satz (ein Mangel verlängert, Kalenderdaten):** Für jede Fristlage, deren Zeitpunkt nach § 8 Abs 2 ein gültiges
    Datum ab 2000 ist: Fehlten bei Fristbeginn die Informationen oder das Rücktrittsformular, endet die Frist in beiden
    Lesarten später als 14 Tage nach dem Beginn (`mangel_verlaengert`, dessen Annahmen hier aus
    `Fristlage.lage_abstaende` folgen). -/
theorem Fristlage.mangel_verlaengert_kalender (f : Fristlage) (hd : f.beginnDatum.gueltig = true)
    (h2000 : 2000 ≤ f.beginnDatum.jahr) (hm : infoMangel f.lage = true ∨ formMangel f.lage = true) :
    f.lage.beginn + 14 < endeKumulativ f.lage ∧ f.lage.beginn + 14 < endeGetrennt f.lage := by
  have a := Fristlage.lage_abstaende f hd h2000
  exact mangel_verlaengert f.lage (Fristlage.lage_geordnet f hd h2000)
    (by omega) hm

/-- **Satz (offen nur im Zusammentreffen, Kalenderdaten):** Für jede Fristlage, deren Zeitpunkt nach § 8 Abs 2 ein
    gültiges Datum ab 2000 ist, gibt das Modell nur dann kein festes Fristende aus, wenn beide Mängel vorlagen und das
    Rücktrittsformular erst nach der Grenze der drei Monate kam oder nie (`offen_nur_bei_beiden_maengeln`). -/
theorem Fristlage.offen_nur_bei_beiden_maengeln_kalender (f : Fristlage) (hd : f.beginnDatum.gueltig = true)
    (h2000 : 2000 ≤ f.beginnDatum.jahr) (k g : Nat) (ho : fristende f.lage = .offen k g) :
    infoMangel f.lage = true ∧ formMangel f.lage = true ∧
    f.lage.grenzeInfo < beginnNach f.lage.beginn f.lage.grenzeFormblatt f.lage.formblatt :=
  offen_nur_bei_beiden_maengeln f.lage (Fristlage.lage_geordnet f hd h2000) k g ho

/-- `Fristlage.beginnDatum_toTag` am Beispiel: Abschluss 10. Juli, Dokument am 20. Juli 2027: Beginn ist der 20. Juli. -/
example : ({ sofort with dokument := ⟨2027, 7, 20⟩ } : Fristlage).beginnDatum.toTag = tag 2027 7 20 := by
  rw [Fristlage.beginnDatum_toTag]; decide

/-- `Fristlage.beginnDatum_gueltig` und `Fristlage.lage_geordnet` an der Fristlage `sofort` (10. Juli 2027). -/
example : sofort.lage.geordnet :=
  let h := Fristlage.beginnDatum_gueltig sofort (by decide) (by decide) (by decide) (by decide)
  Fristlage.lage_geordnet sofort h.1 h.2

/-- `Fristlage.frist_grenzen` an einer Fristlage mit Dokument am 20. Juli 2027 und ohne Informationen: Das Ende liegt
    nicht nach dem 3. August 2028 (20. Juli 2027 plus 380 Tage). Das tatsächliche Ende ist früher, siehe das Beispiel
    darunter. -/
example : endeGetrennt { sofort with dokument := ⟨2027, 7, 20⟩, informationen := none }.lage ≤ tag 2028 8 3 := by
  have h := (Fristlage.frist_grenzen { sofort with dokument := ⟨2027, 7, 20⟩, informationen := none }
    (by decide) (by decide)).2.2
  have hb : ({ sofort with dokument := ⟨2027, 7, 20⟩, informationen := none } : Fristlage).lage.beginn + 380 =
    tag 2028 8 3 := by decide
  exact Nat.le_trans h (Nat.le_of_eq hb)

/-- Dieselbe Fristlage genau: Ohne Informationen endet die Frist nach § 9 Abs 1 Satz 2 drei Monate und 14 Tage nach dem
    Beginn, am 3. November 2027 (20. Oktober 2027 plus 14 Tage), weit unter der Schranke des Satzes. -/
example : endeGetrennt { sofort with dokument := ⟨2027, 7, 20⟩, informationen := none }.lage = tag 2027 11 3 ∧
    endeKumulativ { sofort with dokument := ⟨2027, 7, 20⟩, informationen := none }.lage = tag 2027 11 3 := by decide

/-- `Fristlage.mangel_verlaengert_kalender`: Informationen erst am 1. September 2027 (Abschluss 10. Juli), das Ende liegt nach dem
    24. Juli 2027. -/
example : tag 2027 7 24 < endeGetrennt { sofort with informationen := some ⟨2027, 9, 1⟩ }.lage := by
  have h := (Fristlage.mangel_verlaengert_kalender { sofort with informationen := some ⟨2027, 9, 1⟩ } (by decide) (by decide)
    (Or.inl (by decide))).2
  have hb : ({ sofort with informationen := some ⟨2027, 9, 1⟩ } : Fristlage).lage.beginn + 14 = tag 2027 7 24 := by
    decide
  exact Nat.lt_of_le_of_lt (Nat.le_of_eq hb.symm) h

/-- Dieselbe Fristlage genau: Die Frist beginnt nach § 9 Abs 1 Satz 1 mit dem Erhalt der Informationen am
    1. September 2027 und endet am 15. September 2027. -/
example : endeGetrennt { sofort with informationen := some ⟨2027, 9, 1⟩ }.lage = tag 2027 9 15 ∧
    endeKumulativ { sofort with informationen := some ⟨2027, 9, 1⟩ }.lage = tag 2027 9 15 := by decide

/-- `Fristlage.offen_nur_bei_beiden_maengeln_kalender` an der Lage aus `zusammentreffen_offen`: Das Formblatt (1. März 2028) kam
    nach der Grenze der drei Monate (10. Oktober 2027). -/
example : ({ sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ } : Fristlage).lage.grenzeInfo <
    beginnNach ({ sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ } : Fristlage).lage.beginn
      ({ sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ } : Fristlage).lage.grenzeFormblatt
      ({ sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ } : Fristlage).lage.formblatt :=
  (Fristlage.offen_nur_bei_beiden_maengeln_kalender _ (by decide) (by decide) _ _ zusammentreffen_offen.1).2.2

/-! ## Die allgemeinen Sätze an Beispielen -/

/-- Die Lage ohne Rücktrittsformular ist geordnet (drei Monate vor einem Jahr). -/
theorem ohne_formblatt_geordnet : ({ sofort with ruecktrittsformular := none }.lage).geordnet := by
  unfold Lage.geordnet; decide

/-- `frist_zwischen_14_tagen_und_jahr` und `mangel_verlaengert` an der Lage ohne Rücktrittsformular (Abschluss
    10. Juli 2027): Das Ende liegt nach dem 24. Juli 2027 und nicht nach dem 24. Juli 2028. -/
example : tag 2027 7 24 < endeGetrennt { sofort with ruecktrittsformular := none }.lage ∧
    endeGetrennt { sofort with ruecktrittsformular := none }.lage ≤ tag 2028 7 24 := by
  have h1 := (mangel_verlaengert _ ohne_formblatt_geordnet (by decide) (Or.inr (by decide))).2
  have h2 := (frist_zwischen_14_tagen_und_jahr _ ohne_formblatt_geordnet).2.2
  have hb : ({ sofort with ruecktrittsformular := none }.lage).beginn + 14 = tag 2027 7 24 := by decide
  have hg : ({ sofort with ruecktrittsformular := none }.lage).grenzeFormblatt + 14 = tag 2028 7 24 := by decide
  omega

/-- `ohne_maengel_14_tage` am Beispiel `sofort`: Ende 24. Juli 2027. -/
example : fristende sofort.lage = .am (tag 2027 7 24) :=
  (by decide : tag 2027 7 24 = sofort.lage.beginn + 14) ▸
    ohne_maengel_14_tage sofort.lage (tag 2027 7 10) (tag 2027 7 10) rfl rfl (by decide) (by decide)

/-- `spaeteres_nachholen_nie_frueher` (Lesart `getrennt`): Informationen am 1. September statt am 1. August 2027
    nachgeholt, das Ende kommt nicht früher. -/
example : endeGetrennt { sofort.lage with info := some (tag 2027 8 1) } ≤
    endeGetrennt { sofort.lage with info := some (tag 2027 9 1) } :=
  (spaeteres_nachholen_nie_frueher sofort.lage (tag 2027 8 1) (tag 2027 9 1) (by decide)).1

/-- `nachholen_am_grenztag_gleich` an der Lage `sofort`: Informationen am 10. Oktober 2027 (letzter Tag der drei Monate)
    oder nie, dasselbe Ende. -/
example : endeGetrennt { sofort.lage with info := some sofort.lage.grenzeInfo } =
    endeGetrennt { sofort.lage with info := none } :=
  (nachholen_am_grenztag_gleich sofort.lage (by decide)).1

/-- `offen_nur_bei_beiden_maengeln` an der Lage aus `zusammentreffen_offen`: beide Mängel, Formblatt nach den drei
    Monaten. -/
example : formMangel { sofort with informationen := none, ruecktrittsformular := some ⟨2028, 3, 1⟩ }.lage = true :=
  (offen_nur_bei_beiden_maengeln _ (by unfold Lage.geordnet; decide) _ _ zusammentreffen_offen.1).2.1

/-- `erstreckung_vollstaendig` für den Kredit einer nicht verbundenen Bank beim Nutzungsvergünstigungsvertrag. -/
example : erstreckungAngeordnet .nutzungsverguenstigung (.kredit false) = false :=
  (erstreckung_vollstaendig .nutzungsverguenstigung false).2.2

end AustrianLawLean.TNG.Ruecktritt
