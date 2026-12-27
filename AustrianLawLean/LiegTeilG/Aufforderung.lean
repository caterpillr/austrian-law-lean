import AustrianLawLean.LiegTeilG.Abschreibung
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.DatumJahre
import AustrianLawLean.Grundlagen.HemmungFruehjahr2020
import AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020

/-!
# Liegenschaftsteilungsgesetz: Aufforderung der Buchberechtigten, Einspruch und Ersatzanspruch (§§ 4 bis 7, 9, 14 und 20 LiegTeilG)

Fassung: RIS, geltende Fassung am 13. Dezember 2026, CC BY 4.0. Liegenschaftsteilungsgesetz, BGBl. Nr. 3/1930 (Gesetzesnummer
`10001787`): § 4 (`NOR40138413`, ab 1. Mai 2012), § 5 (`NOR12023811`), § 6 (`NOR40046946`, ab 1. Jänner 2005), § 7 (`NOR12023813`), § 9
(`NOR12023815`), § 14 (`NOR40099958`, ab 1. Jänner 2009), § 20 (`NOR40138415`, ab 1. Mai 2012). Soll ein Teil eines Grundstücks
**lastenfrei** abgeschrieben werden (etwa wenn eine Hypothek nur auf dem Rest haften soll), und liegen die Voraussetzungen des § 13
(`LiegTeilG/Abschreibung.lean`) nicht vor, kann der Eigentümer die Buchberechtigten durch das Gericht auffordern lassen, binnen 30 Tagen
Einspruch zu erheben (Aufforderungsverfahren). Dieses Modul rechnet die Fristen und die wenigen Entscheidungen, die das Gesetz an sie
knüpft.

Zitate:
* **§ 4 Abs 1 LiegTeilG:** „Soll das Trennstück lastenfrei abgeschrieben werden, so kann der Eigentümer des Grundbuchskörpers, von dem es
  abgetrennt werden soll, die Buchberechtigten durch das Grundbuchsgericht auffordern lassen, gegen die lastenfreie Abtrennung binnen 30
  Tagen vom Tage der Zustellung der Aufforderung an Einspruch zu erheben, widrigens die Abschreibung bewilligt wird und der Aufgeforderte
  sein Recht an dem Trennstück zugleich mit der Abschreibung verliert.“
* **§ 5 Abs 1 Satz 1 und Abs 2 LiegTeilG:** „Der Antrag nach § 4, Absatz 1, ist in der Einlage des Grundbuchskörpers, von dem das
  Trennstück abgeschrieben werden soll, anzumerken.“ „(2) Die Anmerkung ist gleichzeitig mit der Bewilligung der Abschreibung, spätestens
  aber zwei Jahre nach der Bewilligung der Anmerkung von Amts wegen zu löschen.“
* **§ 6 LiegTeilG:** „(1) Die Aufforderung ist nach den für die Zustellung von Klagen geltenden Vorschriften zuzustellen. (2) Die Frist für
  den Einspruch kann nicht erstreckt werden. Bei ihrer Berechnung dürfen die Tage des Postenlaufes nicht abgerechnet werden.
  Wiedereinsetzung gegen die Versäumung der Frist findet nicht statt.“
* **§ 7 LiegTeilG:** „(1) Der Einspruch ist bei dem Grundbuchsgerichte mündlich oder schriftlich anzubringen. Von einem Einspruch ist der
  Antragsteller zu verständigen. (2) Verspätete Einsprüche sind von Amts wegen zurückzuweisen.“
* **§ 9 Abs 1 LiegTeilG:** „Ein rechtzeitig erhobener Einspruch hemmt die beabsichtigte Abschreibung; der Angabe von Gründen im Einspruche
  bedarf es nicht.“
* **§ 14 Abs 1 Satz 1 und 5 LiegTeilG:** „Ein Buchberechtigter kann gegen die lastenfreie Abschreibung innerhalb 30 Tagen vom Tag der
  Zustellung des bewilligenden Beschlusses an Einspruch erheben, wenn er behauptet, dass eine der Voraussetzungen für die Zulässigkeit der
  Abschreibung gemäß § 13 Abs. 4 nicht gegeben ist und er der lastenfreien Abschreibung nicht zugestimmt hat.“ […] „Die Bestimmungen des
  § 6 Abs. 2 und der §§ 7 und 10 sind sinngemäß anzuwenden.“
* **§ 20 Abs 1 Satz 1 bis 3 LiegTeilG:** „Ein Eigentümer oder ein Buchberechtigter, der behauptet, durch die bücherliche Durchführung der
  Änderungen in seinen bücherlichen Rechten verletzt zu sein, weil weder Einvernehmen über die Rechtsabtretung bzw. den Rechtsverlust
  besteht, noch ein förmliches Enteignungsverfahren durchgeführt wurde, kann innerhalb von 30 Tagen nach Zustellung des Beschlusses
  Einspruch erheben. Der Einspruch eines Buchberechtigten ist jedoch unbegründet, soweit die Voraussetzungen für die lastenfreie
  Abschreibung nach § 13 Abs. 4 gegeben sind und innerhalb eines Zeitraums von fünf Jahren auch keine Abschreibung auf Grund des § 18
  vorgenommen worden ist. § 14 Abs. 1 zweiter bis fünfter Satz und Abs. 2 gelten für den Einspruch des Eigentümers oder eines
  Buchberechtigten nach dieser Bestimmung sinngemäß.“
* **§ 902 Abs 1 ABGB** (`NOR12018626`, für Lesart 1): „Eine durch Vertrag oder Gesetz bestimmte Frist ist vorbehaltlich anderer Festsetzung so zu
  berechnen, daß bei einer nach Tagen bestimmten Frist der Tag nicht mitgezählt wird, in welchen das Ereignis fällt, von dem der
  Fristenlauf beginnt.“
* **§ 20 Abs 2 Satz 2 und 3 LiegTeilG:** „Der Ersatzanspruch verjährt in drei Jahren nach Ablauf des Tages, an dem der Schaden dem
  Geschädigten bekannt geworden ist, keinesfalls aber vor einem Jahr nach Rechtskraft der Eintragung. Ist dem Geschädigten der Schaden
  nicht bekannt geworden oder ist der Schaden aus einem Verbrechen entstanden, so verjährt der Anspruch erst nach zehn Jahren nach der
  Entstehung des Schadens.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 13. 12. 2026 (`ris.py judikatur "LiegTeilG §4"`, `"LiegTeilG §5"`, `"LiegTeilG §20"`, `"LiegTeilG §13"`, Gericht Justiz; zu § 6
und § 14 null Treffer). Die Rechtssätze wurden im Wortlaut der Abfrage gelesen, nicht die Entscheidungstexte.

* **OGH RS0121708** (`ECLI:AT:OGH0002:2006:RS0121708`, 5 Ob 179/06v, 24. 10. 2006; Normen GBG § 74, LiegTeilG § 3, § 4, § 5): »Die lastenfreie
  Abschreibung iSd § 4 Abs 1 LiegTeilG kann immer nur einen (abzutrennenden) Teil eines Ganzen (des Grundbuchskörpers) meinen. Auf die
  Abschreibung des nur aus einem Grundstück bestehenden Grundbuchskörpers ist diese Bestimmung nicht anwendbar.« **Rechtsprechungssatz**
  `rs0121708_ganzer_grundbuchskoerper` (der Wortlaut des § 4 spricht von „dem Trennstück“; dass er die Abschreibung des ganzen Körpers
  nicht erfasst, steht nicht im Gesetz).
* **OGH RS0122077** (`ECLI:AT:OGH0002:2007:RS0122077`, 5 Ob 88/07p, 8. 5. 2007; Normen ABGB § 485, § 828, § 847, LiegTeilG § 4): »Steht ein
  Servitutsrecht allen Mit- und Wohnungseigentümern der herrschenden Liegenschaft gemeinsam zu, bedarf eine Verfügung darüber der
  Einstimmigkeit aller (§828 ABGB). Eine lastenfreie Abschreibung ohne Zustimmung der Buchberechtigten, und zwar sämtlicher
  Buchberechtigter, kommt daher nicht in Betracht. Bereits der Widerspruch eines einzelnen Mit- und Wohnungseigentümers im Verfahren nach
  §§ 4 ff LiegTeilG reicht aus, eine lastenfreie Abschreibung zur Gänze zu verhindern.« **Rechtsprechungssatz**
  `rs0122077_einer_genuegt`, nur für das **Servitutsrecht, das allen Mit- und Wohnungseigentümern der herrschenden Liegenschaft gemeinsam
  zusteht** (die Übertragung auf andere Gemeinschaften von Buchberechtigten wäre **Analogie** und ist nicht modelliert; der Rechtssatz sagt auch nicht,
  dass die Abschreibung „möglich“ ist, wenn niemand widerspricht: `nichtVerhindert`).
* **OGH RS0127270** (`ECLI:AT:OGH0002:2011:RS0127270`, 5 Ob 134/11h u. a., zuletzt 5 Ob 74/26g; Normen LiegTeilG § 15, § 20): »Der Einspruch
  nach § 20 LiegTeilG idF der GB‑Novelle 2008 (BGBl 2008/100) ist auf die Behauptung des fehlenden Einvernehmens über die
  Rechtsabtretung beziehungsweise die fehlende Enteignung beschränkt.« **Rechtsprechungssatz** `rs0127270_einspruchsgrund` (Auslegung: § 20
  Abs 1 Satz 1 nennt den Grund selbst; der Rechtssatz schließt andere Gründe aus).
* **OGH RS0018226** (`ECLI:AT:OGH0002:1993:RS0018226`, 5 Ob 100/93 u. a., zuletzt 5 Ob 179/06v; Normen ABGB § 364c, LiegTeilG § 4): Der durch
  ein dingliches Veräußerungsverbot Begünstigte »zählt zu den Buchberechtigten im Sinne des § 4 Abs 1 LiegTeilG«. Quelle; das Modell
  kennt die Buchberechtigten nur als Eingabe.
* Zu § 20 vor der Neufassung durch BGBl. I Nr. 100/2008 (RS0066360 »Die Ausschlußfrist des § 20 LiegTeilG ist von Amts wegen zu beachten«, 6 Ob
  815/77 u. a.; RS0109103: § 20 als »abschließende Regelung für alle Geldersatzansprüche«): Quelle, **nicht übertragen**; der Rechtssatz
  nennt die Fassung vor 2009 nicht ausdrücklich, und das Modell stützt keinen Satz darauf.

## Befunde

* **Die Einspruchsfrist beträgt 30 Tage ab Zustellung (`einspruch_grenze`, `einspruch_tag_30`, `rechnerischesEnde_tag`):** Der Tag der Zustellung zählt
  nicht mit (Lesart: § 902 Abs 1 ABGB, zitiert oben), der 30. Tag danach ist der letzte; fällt er nicht auf einen freien Tag, ist der Einspruch am 30. Tag
  rechtzeitig, am 31. verspätet. Fällt er auf einen Samstag, Sonntag oder Feiertag, verlängert Art 5 des Europäischen Übereinkommens über
  die Berechnung von Fristen (Lesart, `Grundlagen/Fristende.lean`) die Frist auf den nächsten Werktag (`einspruch_samstag`); der Karfreitag
  kann dabei offen sein (`einspruch_karfreitag`).
* **Die Postlaufzeit ist offen (§ 6 Abs 2 Satz 2, der Wortlaut ist zweideutig, `Eingabetag`, `einspruchRechtzeitigPost`):** „Bei ihrer Berechnung dürfen die Tage
  des Postenlaufes nicht abgerechnet werden“ lässt sich so lesen, dass der Postlauf nicht von der Frist abzuziehen ist (dann zählt das Einlangen bei Gericht, § 7 Abs 1, und
  der Absender trägt das Risiko), oder so, dass er nicht mitgerechnet wird (dann genügt die Postaufgabe). Das Modell rechnet beide Tage und gibt, wenn sie verschieden ausgehen, `offen`
  (`einspruch_post_lesarten`); eine Entscheidung dazu fand sich nicht. Erstreckung und Wiedereinsetzung gibt es nicht (§ 6 Abs 2 Satz 1 und 3): ein Gesuch darum ändert die Frist nicht
  (`einspruchRechtzeitigTrotzGesuch`, `keine_erstreckung_keine_wiedereinsetzung`), ein verspäteter Einspruch ist nach § 7 Abs 2 zurückzuweisen (`einspruch_verspaetet_zurueckzuweisen`).
* **Ein Mitberechtigter genügt (`rs0122077_einer_genuegt`):** Steht ein Servitutsrecht allen Mit- und Wohnungseigentümern der herrschenden
  Liegenschaft gemeinsam zu, verhindert der Widerspruch eines Einzigen die lastenfreie Abschreibung ganz (OGH RS0122077). Die Übertragung auf
  andere Gemeinschaften von Buchberechtigten ist eine **Analogie** und nicht modelliert; dass die Abschreibung „möglich“ ist, wenn niemand widerspricht, steht nicht im
  Rechtssatz (`nichtVerhindert` heißt nur: kein Mitglied hat widersprochen; für `[]` und leere Gemeinschaften ist es `true`, weil nichts widerspricht).
* **Die Anmerkung ist spätestens nach zwei Jahren zu löschen (`anmerkung_zwei_jahre`, `anmerkung_laenge`):** Die Löschung von Amts wegen hat spätestens
  zwei Jahre nach der Bewilligung der Anmerkung zu erfolgen (Pflicht des Gerichts, keine Frist für Parteien); das sind 730 oder 731 Tage (für jedes Datum ab dem Jahr 2000 bewiesen).
* **Der Ersatzanspruch nach § 20 Abs 2 verjährt nie vor einem Jahr nach Rechtskraft der Eintragung
  (`verjaehrung_nach_rechtskraft`, `verjaehrung_drei_jahre_dominiert`):** Ist dem Geschädigten der Schaden erst nach der Rechtskraft
  bekannt geworden, gelten die drei Jahre ab Kenntnis (für alle gültigen Daten ab 2000 bewiesen); wird er schon lange vor der
  Rechtskraft bekannt, gilt ein Jahr nach der Rechtskraft (`verjaehrung_beispiel_rechtskraft`). Das Ende rückt, wenn es auf einen Samstag, Sonntag oder Feiertag
  fällt, auf den nächsten Werktag (`verjaehrungEnde`, `verjaehrung_beispiel_samstag`; Annahme 3); am Karfreitag ist es offen.

**Annahmen (Lesarten):** (1) Fristen nach Tagen: Der Tag der Zustellung zählt nicht, das rechnerische Ende ist Zustellung plus 30 Tage
(`Grundlagen.Datum.plusTage`). (2) Ein Ende an einem freien Tag verschiebt sich nach Art 5 des Fristenübereinkommens
(`Grundlagen.Fristende.Regel.zivilrecht`); gestützt auf OGH RS0060996 (Rechtsmittelfrist im Grundbuchsverfahren, zitiert in
`Grundlagen/Fristende.lean`); eine Entscheidung, die das für die Einspruchsfristen des LiegTeilG sagt, fand sich nicht. (3) Die Verjährung
des § 20 Abs 2 endet mit Ablauf des Tages, der durch seine Benennung dem Tag der Kenntnis entspricht (Lesart zu § 902 Abs 2 ABGB), und rückt, wenn dieser Tag auf einen
Samstag, Sonntag oder Feiertag fällt, auf den nächsten Werktag: OGH RS0017550 wendet § 903 letzter Satz ABGB ausdehnend auch auf Verjährungsfristen an (so rechnen
`ABGB.VerjaehrungHemmung.endeZivil` und `AStG.Verjaehrungshemmung.zivilEnde`; zitiert in `Grundlagen/Fristende.lean`), und für den Samstag gilt die Voreinstellung des Zivilrechts
(Art 5 EuFrÜb, `Regel.zivilrecht`). Der Rechtssatz betrifft Verjährungsfristen des ABGB; die Übertragung auf die Verjährung des Ersatzanspruchs nach § 20 Abs 2 LiegTeilG ist
**Analogie**. Am Karfreitag ist das Ende offen (Notifikation; `Ende.offen`).
(4) Bei einem Schaden aus einem Verbrechen und bekanntem Schaden gilt die spätere der beiden Fristen (der Wortlaut „erst nach zehn Jahren“
sagt, dass der Anspruch nicht vorher verjährt). (5) Der Zeitraum von fünf Jahren in § 20 Abs 1 Satz 2 wird wie in
`Abschreibung.abs4Z3` gerechnet. (6) „Soweit“ im § 20 Abs 1 Satz 2 wird nicht geteilt: Das Modell kennt nur „unbegründet“ (alles) oder nicht. (7) Bei nie bekannt gewordenem Schaden gilt nur
die Frist von zehn Jahren; die Untergrenze „vor einem Jahr nach Rechtskraft“ (Satz 2) wird dort nicht angewandt (sie gehört zur Dreijahresfrist).
(8) § 5 Abs 2: Der Tag, der zwei Jahre nach der Bewilligung der Anmerkung liegt (Klemmregel am 29. Februar), ist der späteste Tag der Löschung.
(9) Zum Postlauf (§ 6 Abs 2 Satz 2) rechnet das Modell beide Lesarten (Einlangen bei Gericht, Postaufgabe) und gibt dazwischen `offen`; ein Beleg (Entscheidung, Materialien)
fand sich nicht, die allgemeine Regel für die Postaufgabe gerichtlicher Eingaben wurde nicht geprüft (offener Punkt). `einspruchRechtzeitig` selbst rechnet mit dem Tag, den der Aufrufer
nennt (die Lesart steht in `einspruchRechtzeitigPost`).

## Nicht modelliert

* Die Zustellung nach den Vorschriften für Klagen (§ 6 Abs 1, § 19 Abs 1) und die Höhe des Schadenersatzes nach § 20 Abs 2.
* Was dieses Modul nicht rechnet, steht in eigenen Modulen: Einspruchsfolgen, Unwirksamerklärung, Wiederherstellung und das Verschulden (`Einspruchsverfahren`), die Rangordnung (`Abschreibungsverfahren`), die §§ 15 bis 22
  (`Anlagenverfahren`), zwei Gerichte (`ZweiGerichte`), Grundkataster, Geldstrafe und Rechtsmittel (`Grundkataster`).

**Mutation (23. 12. 2026), geänderte Definitionen `einspruchRechtzeitigTrotzGesuch`:** 3 Mutanten, 3 gültig, 3 getötet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 4 bis 7, 9, 14, 20 LiegTeilG, OGH RS0121708, RS0122077, RS0127270 | `einspruch_grenze`, `einspruch_vor_ende_rechtzeitig`, `rs0122077_einer_genuegt`, `anmerkung_laenge`, `verjaehrung_nach_rechtskraft`, `verjaehrung_drei_jahre_dominiert`

namespace AustrianLawLean.LiegTeilG.Aufforderung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Regel argKalender)

/-! ## Wann das Aufforderungsverfahren möglich ist (OGH RS0121708) -/

/-- Was lastenfrei abgeschrieben werden soll. -/
inductive Gegenstand where
  /-- Ein Teil eines Grundbuchskörpers (ein Trennstück neben dem Rest). -/
  | teil
  /-- Ein nur aus einem Grundstück bestehender Grundbuchskörper als Ganzes. -/
  | ganzerGrundbuchskoerper
  deriving DecidableEq, Repr

/-- § 4 Abs 1 in der Auslegung von OGH RS0121708: Das Aufforderungsverfahren gibt es nur für die Abschreibung eines **Teils**, nicht für die
    des ganzen, nur aus einem Grundstück bestehenden Grundbuchskörpers. -/
def aufforderungAnwendbar : Gegenstand → Bool
  | .teil => true
  | .ganzerGrundbuchskoerper => false

/-- **Rechtsprechungssatz (OGH RS0121708):** Beim ganzen Grundbuchskörper gibt es kein Aufforderungsverfahren; beim Teil schon. -/
theorem rs0121708_ganzer_grundbuchskoerper :
    aufforderungAnwendbar .teil = true ∧ aufforderungAnwendbar .ganzerGrundbuchskoerper = false := by decide

/-! ## Die Einspruchsfrist (§ 4 Abs 1, § 6 Abs 2, § 7, § 9, § 14 Abs 1, § 20 Abs 1) -/

/-- Die Zahl der Tage der Einspruchsfrist: „30 Tagen“ (§ 4 Abs 1), „innerhalb 30 Tagen“ (§ 14 Abs 1 Satz 1), „innerhalb von 30 Tagen“
    (§ 20 Abs 1 Satz 1).
    @key 10001787/p4/abs1 -/
def einspruchsfristTage : Nat := 30

/-- Das rechnerische Ende der Einspruchsfrist: der Tag der Zustellung (Aufforderung nach § 4, bewilligender Beschluss nach § 14 und § 20)
    plus 30 Tage (Lesart 1: der Tag der Zustellung zählt nicht mit). -/
def rechnerischesEnde (zustellung : Datum) : Datum := Datum.plusTage zustellung einspruchsfristTage

/-- **Rechtzeitigkeit des Einspruchs** am Tag `erhoben` (der maßgebliche Tag: Einlangen bei Gericht, § 7 Abs 1, oder Postaufgabe, § 6 Abs 2 Satz 2; welcher es
    ist, regelt `einspruchRechtzeitigPost`): `ja`: rechtzeitig (beim Einspruch gegen die Aufforderung nach § 4 hemmt er dann die Abschreibung, § 9 Abs 1; beim Einspruch nach § 14 und § 20 ist die Abschreibung schon bewilligt, dort gibt es nichts zu hemmen); `nein`: verspätet, er ist von Amts wegen zurückzuweisen
    (§ 7 Abs 2); `offen`: hängt davon ab, ob der Karfreitag nach Art 5 des Fristenübereinkommens noch ein freier Tag ist (Wertung `karfreitag`).
    Erstreckung und Wiedereinsetzung gibt es nicht (§ 6 Abs 2 Satz 1 und 3): das Ergebnis `nein` steht dann fest.
    Für eine Zustellung oder Erhebung vor dem 1. Jänner 2000 bleibt die Antwort `offen`: Die Tageszählung des Modells beginnt erst dort.
    Frühjahr 2020: Ob die Einspruchsfrist eine Verfahrensfrist ist, die neu zu laufen begann (§ 1 Abs 1 1. COVID-19-JuBG, ab 1. Mai), oder eine Frist für eine Erklärung bei Gericht, die nur gehemmt war
    (§ 2), ist nicht entschieden: Bis zum Ende nach § 2 `ja`, nach dem Ende nach § 1 `nein`, dazwischen `offen`.
    @key 10001787/p7@NOR12023813/abs2
    @key 20011087/p2/t1 -/
def einspruchRechtzeitig (karfreitag : Wertung) (zustellung erhoben : Datum) : Wertung :=
  if Datum.lt zustellung ⟨2000, 1, 1⟩ = true ∨ Datum.lt erhoben ⟨2000, 1, 1⟩ = true then .offen
  else
    let k := argKalender karfreitag
    let t := Datum.toTag zustellung
    let e := Datum.toTag (rechnerischesEnde zustellung)
    let gehemmt := (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.ende .zivilrecht k t e).rechtzeitig (Datum.toTag erhoben)
    let neu := (Regel.zivilrecht.ende k (AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.beginnNach t (Regel.zivilrecht.ende k e).spaet + einspruchsfristTage)).rechtzeitig (Datum.toTag erhoben)
    if gehemmt = neu then gehemmt else .offen

/-- **Grenze der Rechnung:** Ab dem 1. Jänner 2000 wird gerechnet, davor bleibt die Antwort `offen`, auch wenn nur einer der beiden Tage
    davor liegt. -/
theorem einspruch_vor_2000_offen :
    einspruchRechtzeitig .offen ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ = .ja ∧ einspruchRechtzeitig .offen ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ = .offen ∧
    einspruchRechtzeitig .offen ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ = .offen := by decide

/-- **Satz:** Das rechnerische Ende liegt genau 30 Tage nach der Zustellung (für jedes Datum). -/
theorem rechnerischesEnde_tag (zustellung : Datum) :
    Datum.toTag (rechnerischesEnde zustellung) = Datum.toTag zustellung + 30 :=
  Datum.toTag_plusTage zustellung einspruchsfristTage

/-- **Grenze beidseitig (§ 4 Abs 1, § 6 Abs 2):** Die Aufforderung wird am Montag, 7. September 2026 zugestellt; das rechnerische Ende ist
    Mittwoch, der 7. Oktober 2026 (kein freier Tag). Der Einspruch am 7. Oktober ist rechtzeitig, am 8. Oktober verspätet. -/
theorem einspruch_grenze :
    Datum.toTag ⟨2026, 10, 7⟩ = Datum.toTag ⟨2026, 9, 7⟩ + 30 ∧
    einspruchRechtzeitig .offen ⟨2026, 9, 7⟩ ⟨2026, 10, 7⟩ = .ja ∧ einspruchRechtzeitig .offen ⟨2026, 9, 7⟩ ⟨2026, 10, 8⟩ = .nein := by decide

/-- **Beispiel (der 30. Tag nach dem Tag der Zustellung):** Zustellung am 13. Oktober 2026 (Dienstag): rechnerisches Ende Donnerstag, 12.
    November 2026. Einspruch am 12. November rechtzeitig, am 13. November verspätet; Einspruch schon am Tag der Zustellung rechtzeitig. -/
theorem einspruch_tag_30 :
    einspruchRechtzeitig .offen ⟨2026, 10, 13⟩ ⟨2026, 10, 13⟩ = .ja ∧ einspruchRechtzeitig .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ = .ja ∧
    einspruchRechtzeitig .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 13⟩ = .nein := by decide

/-- **Beispiel (Fristende an einem Samstag, Lesart 2):** Zustellung am Donnerstag, 5. November 2026: rechnerisches Ende Samstag, 5.
    Dezember 2026; der nächste Werktag ist Montag, 7. Dezember 2026. Einspruch am 5. und am 7. Dezember rechtzeitig, am 8. Dezember
    verspätet. -/
theorem einspruch_samstag :
    einspruchRechtzeitig .offen ⟨2026, 11, 5⟩ ⟨2026, 12, 5⟩ = .ja ∧ einspruchRechtzeitig .offen ⟨2026, 11, 5⟩ ⟨2026, 12, 7⟩ = .ja ∧
    einspruchRechtzeitig .offen ⟨2026, 11, 5⟩ ⟨2026, 12, 8⟩ = .nein := by decide

/-- **Beispiel (Karfreitag als Fristende, offen):** Zustellung am Mittwoch, 24. Februar 2027: rechnerisches Ende Freitag, 26. März 2027, der
    Karfreitag. Am Karfreitag selbst ist der Einspruch rechtzeitig; am Samstag, 27. März, hängt es davon ab, ob der Karfreitag noch als
    notifizierter freier Tag gilt: `offen` bei offener Wertung, `ja` wenn er gilt (das Ende rückt auf Dienstag, 30. März), `nein` wenn nicht. -/
theorem einspruch_karfreitag :
    einspruchRechtzeitig .offen ⟨2027, 2, 24⟩ ⟨2027, 3, 26⟩ = .ja ∧ einspruchRechtzeitig .offen ⟨2027, 2, 24⟩ ⟨2027, 3, 27⟩ = .offen ∧
    einspruchRechtzeitig .ja ⟨2027, 2, 24⟩ ⟨2027, 3, 27⟩ = .ja ∧ einspruchRechtzeitig .nein ⟨2027, 2, 24⟩ ⟨2027, 3, 27⟩ = .nein := by decide

/-- **Satz (§ 7 Abs 2, Wortlaut):** Ein Einspruch, der nach dem spätestmöglichen Ende einlangt, ist verspätet (`nein`), auch wenn die
    Wertung zum Karfreitag offen ist: ein Beispiel für die Regel, dass es keine Wiedereinsetzung gibt. -/
theorem einspruch_verspaetet_zurueckzuweisen :
    einspruchRechtzeitig .offen ⟨2026, 9, 7⟩ ⟨2026, 11, 1⟩ = .nein := by decide

/-- Womit ein Aufgeforderter die Frist verlängern will. -/
inductive Fristgesuch where
  | keines
  | erstreckung (beantragtBis : Datum)
  | wiedereinsetzung
  deriving DecidableEq, Repr

/-- § 6 Abs 2 Satz 1 und 3: Ist der Einspruch rechtzeitig, wenn um Erstreckung oder Wiedereinsetzung angesucht wurde? Ein Gesuch ändert nichts, die gesetzliche Frist gilt.
    @key 10001787/p6/abs2/satz1
    @key 10001787/p6/abs2/satz3 -/
def einspruchRechtzeitigTrotzGesuch (karfreitag : Wertung) (gesuch : Fristgesuch) (zustellung erhoben : Datum) : Wertung :=
  match gesuch with
  | .keines => einspruchRechtzeitig karfreitag zustellung erhoben
  | .erstreckung _ => einspruchRechtzeitig karfreitag zustellung erhoben
  | .wiedereinsetzung => einspruchRechtzeitig karfreitag zustellung erhoben

/-- **Satz:** Ein Einspruch nach Fristende bleibt verspätet, auch wenn um Erstreckung bis zu einem späteren Tag oder um Wiedereinsetzung angesucht wurde. -/
theorem keine_erstreckung_keine_wiedereinsetzung :
    einspruchRechtzeitigTrotzGesuch .offen (.erstreckung ⟨2026, 11, 30⟩) ⟨2026, 9, 7⟩ ⟨2026, 10, 8⟩ = .nein ∧
    einspruchRechtzeitigTrotzGesuch .offen .wiedereinsetzung ⟨2026, 9, 7⟩ ⟨2026, 10, 8⟩ = .nein ∧
    einspruchRechtzeitigTrotzGesuch .offen .keines ⟨2026, 9, 7⟩ ⟨2026, 10, 7⟩ = .ja ∧
    einspruchRechtzeitigTrotzGesuch .offen .keines ⟨2026, 9, 7⟩ ⟨2026, 10, 8⟩ = .nein ∧
    einspruchRechtzeitigTrotzGesuch .offen (.erstreckung ⟨2026, 11, 30⟩) ⟨2026, 9, 7⟩ ⟨2026, 10, 7⟩ = .ja ∧
    einspruchRechtzeitigTrotzGesuch .offen .wiedereinsetzung ⟨2026, 9, 7⟩ ⟨2026, 10, 7⟩ = .ja := by decide

/-- Welcher Tag für die Rechtzeitigkeit des Einspruchs zählt (§ 6 Abs 2 Satz 2: „Bei ihrer Berechnung dürfen die Tage des Postenlaufes nicht abgerechnet werden“; **offene Lesart**). -/
inductive Eingabetag where
  /-- Der Tag, an dem der Einspruch bei Gericht einlangt (§ 7 Abs 1); der Postlauf wird von der Frist nicht abgezogen, der Absender trägt das Risiko. -/
  | einlangen
  /-- Der Tag der Postaufgabe; der Postlauf wird nicht mitgerechnet. -/
  | postaufgabe
  deriving DecidableEq, Repr

/-- Rechtzeitigkeit des Einspruchs nach einer Lesart des § 6 Abs 2 Satz 2. -/
def einspruchRechtzeitigNach (l : Eingabetag) (karfreitag : Wertung) (zustellung postaufgabe einlangen : Datum) : Wertung :=
  einspruchRechtzeitig karfreitag zustellung (match l with | .einlangen => einlangen | .postaufgabe => postaufgabe)

/-- **Rechtzeitigkeit des Einspruchs bei Postaufgabe** (§ 6 Abs 2 Satz 2, § 7 Abs 1): Beide Lesarten gerechnet; gehen sie gleich aus, steht die Antwort fest, sonst
    ist sie `offen`. Eine Entscheidung zur Frage fand sich nicht.
    @key 10001787/p6/abs2/satz2 -/
def einspruchRechtzeitigPost (karfreitag : Wertung) (zustellung postaufgabe einlangen : Datum) : Wertung :=
  let a := einspruchRechtzeitigNach .einlangen karfreitag zustellung postaufgabe einlangen
  let b := einspruchRechtzeitigNach .postaufgabe karfreitag zustellung postaufgabe einlangen
  if a = b then a else .offen

/-- **Beispiel (Postlauf, beide Lesarten):** Zustellung am Dienstag, 13. Oktober 2026 (Ende Donnerstag, 12. November 2026). Aufgabe zur Post am 12. November, Einlangen am
    13. November: Nach der Lesart „Einlangen“ ist der Einspruch verspätet (`nein`), nach der Lesart „Postaufgabe“ rechtzeitig (`ja`), also `offen`. Langt er schon am 12. November ein, ist er nach
    beiden Lesarten rechtzeitig; langt er am 14. November nach Aufgabe am 13. November ein, nach beiden verspätet. -/
theorem einspruch_post_lesarten :
    einspruchRechtzeitigNach .einlangen .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ ⟨2026, 11, 13⟩ = .nein ∧
    einspruchRechtzeitigNach .postaufgabe .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ ⟨2026, 11, 13⟩ = .ja ∧
    einspruchRechtzeitigPost .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ ⟨2026, 11, 13⟩ = .offen ∧
    einspruchRechtzeitigPost .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 12⟩ ⟨2026, 11, 12⟩ = .ja ∧
    einspruchRechtzeitigPost .offen ⟨2026, 10, 13⟩ ⟨2026, 11, 13⟩ ⟨2026, 11, 14⟩ = .nein := by decide

/-- **Satz:** Ein Einspruch am Tag der Zustellung oder davor (bis zum rechnerischen Ende) ist rechtzeitig: Für jede Zustellung und jeden Tag
    `erhoben` ab dem 1. Jänner 2000 mit `toTag erhoben ≤ toTag (rechnerischesEnde zustellung)` ist die Wirkung `ja`, bei jeder Wertung zum Karfreitag. Das
    Verschieben des Fristendes macht die Frist nie kürzer. -/
theorem einspruch_vor_ende_rechtzeitig (w : Wertung) (zustellung erhoben : Datum)
    (h : Datum.toTag erhoben ≤ Datum.toTag (rechnerischesEnde zustellung))
    (hz : Datum.lt zustellung ⟨2000, 1, 1⟩ = false) (he : Datum.lt erhoben ⟨2000, 1, 1⟩ = false) :
    einspruchRechtzeitig w zustellung erhoben = .ja := by
  unfold einspruchRechtzeitig
  simp only [hz, he, Bool.false_eq_true, or_self, ↓reduceIte]
  have a := Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (AustrianLawLean.Grundlagen.HemmungFruehjahr2020.le_ende_frueh .zivilrecht (argKalender w) zustellung.toTag _ _ h)
  have hn : Datum.toTag (rechnerischesEnde zustellung) ≤
      AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.beginnNach zustellung.toTag
        (Regel.zivilrecht.ende (argKalender w) (rechnerischesEnde zustellung).toTag).spaet + einspruchsfristTage := by
    rw [rechnerischesEnde_tag]
    exact Nat.add_le_add_right (AustrianLawLean.Grundlagen.GerichtsfristFruehjahr2020.le_beginnNach _ _) 30
  have b := Fristende.rechtzeitig_ja_wenn_le_frueh _ _
    (Nat.le_trans h (Nat.le_trans hn (Fristende.ende_frueh_nie_frueher Regel.zivilrecht (argKalender w) _)))
  simp only [a, b, ↓reduceIte]

/-! ## Gründe des Einspruchs (§ 14 Abs 1, § 20 Abs 1) -/

/-- § 14 Abs 1 Satz 1: Ein Buchberechtigter kann gegen die lastenfreie Abschreibung Einspruch erheben, wenn er behauptet, dass eine der
    Voraussetzungen des § 13 Abs 4 nicht gegeben ist, **und** er der lastenfreien Abschreibung nicht zugestimmt hat. Die Behauptung ist
    Tatsache; ob eine Zustimmung vorliegt, ist eine `Wertung` (eine Erklärung kann auszulegen sein). -/
def einspruch14Statthaft (behauptetFehlen : Bool) (zugestimmt : Wertung) : Wertung :=
  Wertung.und (Wertung.ofBool behauptetFehlen) (Wertung.nicht zugestimmt)

/-- § 14 Abs 1 Satz 1: Alle Ausgänge. Ohne Behauptung oder nach Zustimmung ist der Einspruch nicht statthaft; ist die Zustimmung strittig,
    bleibt es offen. -/
theorem einspruch14_ausgaenge :
    einspruch14Statthaft true .nein = .ja ∧ einspruch14Statthaft true .ja = .nein ∧ einspruch14Statthaft true .offen = .offen ∧
    einspruch14Statthaft false .nein = .nein ∧ einspruch14Statthaft false .offen = .nein := by decide

/-- **Satz (§ 13 Abs 5 Z 3 und § 14 Abs 1 Satz 1 zusammen):** Dieselbe Zustimmung, die eine Last nach § 13 Abs 5 nicht als Belastung
    gelten lässt (`Last.zugestimmt`), schließt den Einspruch ihres Berechtigten aus. -/
theorem zustimmung_keine_belastung_kein_einspruch (l : Abschreibung.Last) (behauptetFehlen : Bool) (h : l.zugestimmt = true) :
    l.giltAlsBelastung = false ∧ einspruch14Statthaft behauptetFehlen (Wertung.ofBool l.zugestimmt) = .nein := by
  refine ⟨by simp [Abschreibung.Last.giltAlsBelastung, h], ?_⟩
  rw [h]
  cases behauptetFehlen <;> decide

/-- Ein behaupteter Grund eines Einspruchs nach § 20 Abs 1 Satz 1. -/
inductive Einspruchsgrund where
  /-- Es besteht weder Einvernehmen über die Rechtsabtretung bzw. den Rechtsverlust noch wurde ein förmliches Enteignungsverfahren durchgeführt. -/
  | fehlendesEinvernehmen
  /-- Jeder andere Grund. -/
  | anderer
  deriving DecidableEq, Repr

/-- § 20 Abs 1 Satz 1 in der Auslegung von OGH RS0127270: Der Einspruch ist auf die Behauptung des fehlenden Einvernehmens über die
    Rechtsabtretung bzw. die fehlende Enteignung beschränkt; nur dieser Grund trägt ihn.
    @key 10001787/p20/abs1/satz1 -/
def einspruch20Traegt : Einspruchsgrund → Bool
  | .fehlendesEinvernehmen => true
  | .anderer => false

/-- **Rechtsprechungssatz (OGH RS0127270):** Ein Einspruch nach § 20 wird genau von der Behauptung fehlenden Einvernehmens getragen; jeder
    andere Grund trägt ihn nicht. -/
theorem rs0127270_einspruchsgrund (g : Einspruchsgrund) : einspruch20Traegt g = true ↔ g = .fehlendesEinvernehmen := by
  cases g <;> simp [einspruch20Traegt]

/-- § 20 Abs 1 Satz 2: Der Einspruch eines Buchberechtigten ist unbegründet, soweit die Voraussetzungen für die lastenfreie Abschreibung
    nach § 13 Abs 4 gegeben sind (`Abschreibung.abs4`) **und** innerhalb von fünf Jahren keine Abschreibung auf Grund des § 18 vorgenommen
    worden ist (gerechnet wie `Abschreibung.abs4Z3`, Annahme 5). `ja`: unbegründet; `nein`: kann begründet sein; `offen`: hängt von einer
    offenen Wertung ab.
    @key 10001787/p20/abs1/satz2 -/
def einspruchBuchberechtigterUnbegruendet (f : Abschreibung.Fall) (fruehereAbschreibungNach18 : Option Datum) : Wertung :=
  Wertung.und (Abschreibung.abs4 f) (Wertung.ofBool (Abschreibung.abs4Z3 fruehereAbschreibungNach18 f.bewilligung))

/-- **Beispiel (alle Ausgänge):** Mit dem Beispiel aus `Abschreibung.beispielBelastet` ist Abs 4 erfüllt; ohne frühere Abschreibung nach § 18
    ist der Einspruch des Buchberechtigten unbegründet (`ja`); mit einer solchen am 13. 12. 2021 nicht (`nein`); bei offener Dienstbarkeit
    ohne frühere Abschreibung `offen`. -/
theorem einspruch20_unbegruendet_beispiele :
    einspruchBuchberechtigterUnbegruendet Abschreibung.beispielBelastet none = .ja ∧
    einspruchBuchberechtigterUnbegruendet Abschreibung.beispielBelastet (some ⟨2021, 12, 13⟩) = .nein ∧
    einspruchBuchberechtigterUnbegruendet { Abschreibung.beispielBelastet with dienstbarkeitUnbehindert := .offen } none = .offen := by decide

/-! ## Servitutsrecht der Mit- und Wohnungseigentümer der herrschenden Liegenschaft (OGH RS0122077) -/

/-- Ein Servitutsrecht, das allen Mit- und Wohnungseigentümern der herrschenden Liegenschaft gemeinsam zusteht (die Fallgruppe des OGH
    RS0122077): je Mit- oder Wohnungseigentümer, ob er im Verfahren nach §§ 4 ff widersprochen hat. Für andere Gemeinschaften von Buchberechtigten
    gilt der Rechtssatz nicht ohne Weiteres (Analogie, nicht modelliert). -/
abbrev Gemeinschaft := List Bool

/-- Die lastenfreie Abschreibung ist, soweit es diese Servitutsrechte betrifft, **nicht verhindert**, wenn kein Mitglied irgendeiner Gemeinschaft
    widersprochen hat. `true` heißt nur das, nicht ‚die Abschreibung ist möglich‘ (RS0122077 sagt nur, was einen Widerspruch bewirkt; für `[]` und leere
    Gemeinschaften ist es `true`, weil niemand widerspricht). -/
def nichtVerhindert (bs : List Gemeinschaft) : Bool := bs.all (fun b => !b.any id)

/-- **Rechtsprechungssatz (OGH RS0122077, nur für das Servitutsrecht der Mit- und Wohnungseigentümer der herrschenden Liegenschaft):** Widerspricht auch nur
    ein einziger Mit- oder Wohnungseigentümer, ist die lastenfreie Abschreibung verhindert (`nichtVerhindert = false`), wie viele auch nicht widersprechen. -/
theorem rs0122077_einer_genuegt (b : Gemeinschaft) (bs : List Gemeinschaft) (hb : b ∈ bs) (h : true ∈ b) :
    nichtVerhindert bs = false := by
  unfold nichtVerhindert
  rw [Bool.eq_false_iff]
  intro hall
  rw [List.all_eq_true] at hall
  have := hall b hb
  have : b.any id = true := List.any_eq_true.mpr ⟨true, h, rfl⟩
  simp_all

/-- **Beispiel zu `rs0122077_einer_genuegt` und Gegenbeispiel (Nicht-Leerheit):** Eine Gemeinschaft aus drei Eigentümern, einer widerspricht:
    verhindert. Niemand widerspricht: nicht verhindert (das sagt nichts darüber, ob die Abschreibung zu bewilligen ist). -/
theorem gemeinschaft_beispiele :
    nichtVerhindert [[false, true, false]] = false ∧ nichtVerhindert [[false, false, false], [false]] = true := by decide

/-! ## Die Anmerkung (§ 5 Abs 2) -/

/-- § 5 Abs 2: Die Anmerkung ist „spätestens aber zwei Jahre nach der Bewilligung der Anmerkung“ von Amts wegen zu löschen: das späteste Datum
    ist die Bewilligung plus zwei Jahre.
    @key 10001787/p5/abs2 -/
def loeschungSpaetestens (bewilligungAnmerkung : Datum) : Datum := Datum.plusJahre bewilligungAnmerkung 2

/-- **Satz (§ 5 Abs 2):** Zwei Jahre sind 730 oder 731 Tage, für jedes gültige Datum ab dem Jahr 1600 (aus `Grundlagen.Datum.zwei_jahre_laenge`). -/
theorem anmerkung_laenge (d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    Datum.toTag d + 730 ≤ Datum.toTag (loeschungSpaetestens d) ∧ Datum.toTag (loeschungSpaetestens d) ≤ Datum.toTag d + 731 :=
  Datum.zwei_jahre_laenge d hd h1600

/-- **Beispiel zu `anmerkung_laenge`, beide Grenzen:** Bewilligung am 1. März 2025: 730 Tage bis zum 1. März 2027; am 13. Dezember 2026: 731
    Tage bis zum 13. Dezember 2028 (der 29. Februar 2028 liegt dazwischen). -/
theorem anmerkung_zwei_jahre :
    loeschungSpaetestens ⟨2025, 3, 1⟩ = ⟨2027, 3, 1⟩ ∧ Datum.toTag ⟨2027, 3, 1⟩ = Datum.toTag ⟨2025, 3, 1⟩ + 730 ∧
    loeschungSpaetestens ⟨2026, 12, 13⟩ = ⟨2028, 12, 13⟩ ∧ Datum.toTag ⟨2028, 12, 13⟩ = Datum.toTag ⟨2026, 12, 13⟩ + 731 := by decide

/-! ## Verjährung des Ersatzanspruchs (§ 20 Abs 2) -/

/-- § 20 Abs 2 Satz 2 und 3: der **rechnerische** letzte Tag, an dem der Ersatzanspruch noch nicht verjährt ist (Tageszahl, Annahmen 3 und 4), ohne die Verschiebung auf einen
    Werktag (`verjaehrungEnde`).
    `kenntnis`: der Tag, an dem der Schaden dem Geschädigten bekannt wurde (`none`: nicht bekannt geworden); `rechtskraft`: Rechtskraft der
    Eintragung; `entstanden`: Entstehung des Schadens; `verbrechen`: Schaden aus einem Verbrechen.
    @key 10001787/p20/abs2/satz2
    @key 10001787/p20/abs2/satz3 -/
def verjaehrungRechnerischesEnde (kenntnis : Option Datum) (rechtskraft entstanden : Datum) (verbrechen : Bool) : Nat :=
  let lang := Datum.toTag (Datum.plusJahre entstanden 10)
  match kenntnis with
  | none => lang
  | some k =>
    let kurz := max (Datum.toTag (Datum.plusJahre k 3)) (Datum.toTag (Datum.plusJahre rechtskraft 1))
    if verbrechen then max kurz lang else kurz

/-- **Das Ende der Verjährung des Ersatzanspruchs** (§ 20 Abs 2, Annahme 3): das rechnerische Ende, auf den nächsten Werktag verschoben, wenn es auf einen Samstag, Sonntag oder Feiertag
    fällt (§ 903 letzter Satz ABGB nach OGH RS0017550, Art 5 EuFrÜb: `Regel.zivilrecht`, **Analogie** für diese Verjährung). Am Karfreitag ist das Ende offen (Wertung `karfreitag`, `Ende.offen`). -/
def verjaehrungEnde (karfreitag : Wertung) (kenntnis : Option Datum) (rechtskraft entstanden : Datum) (verbrechen : Bool) : Fristende.Ende :=
  Regel.zivilrecht.ende (argKalender karfreitag) (verjaehrungRechnerischesEnde kenntnis rechtskraft entstanden verbrechen)

/-- Ist der Anspruch am Tag `heute` verjährt? `ja` nach dem spätesten möglichen Ende, `nein` bis zum frühesten, dazwischen `offen` (Karfreitag).
    Liegt einer der genannten Tage vor dem 1. Jänner 2000, bleibt die Antwort `offen`: Die Tageszählung des Modells beginnt erst dort. -/
def verjaehrt (karfreitag : Wertung) (kenntnis : Option Datum) (rechtskraft entstanden : Datum) (verbrechen : Bool) (heute : Datum) : Wertung :=
  if ([rechtskraft, entstanden, heute] ++ kenntnis.toList).any (fun d => Datum.lt d ⟨2000, 1, 1⟩) then .offen
  else Wertung.nicht ((verjaehrungEnde karfreitag kenntnis rechtskraft entstanden verbrechen).rechtzeitig (Datum.toTag heute))

/-- **Grenze der Zählung:** Mit allen Tagen ab dem 1. Jänner 2000 wird gerechnet; liegt irgendeiner davor, bleibt die Antwort `offen`. -/
theorem verjaehrt_vor_2000_offen :
    verjaehrt .offen (some ⟨2000, 1, 1⟩) ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ false ⟨2000, 1, 1⟩ = .nein ∧
    verjaehrt .offen (some ⟨1999, 12, 31⟩) ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ false ⟨2000, 1, 1⟩ = .offen ∧
    verjaehrt .offen none ⟨1999, 12, 31⟩ ⟨2000, 1, 1⟩ false ⟨2000, 1, 1⟩ = .offen ∧
    verjaehrt .offen none ⟨2000, 1, 1⟩ ⟨1999, 12, 31⟩ false ⟨2000, 1, 1⟩ = .offen ∧
    verjaehrt .offen none ⟨2000, 1, 1⟩ ⟨2000, 1, 1⟩ false ⟨1999, 12, 31⟩ = .offen := by decide +kernel

/-- **Satz (§ 20 Abs 2 Satz 2, „keinesfalls aber vor einem Jahr nach Rechtskraft“):** Ist der Schaden bekannt und kein Verbrechen, endet die
    Frist (rechnerisch) nie vor dem Tag, der ein Jahr nach der Rechtskraft liegt; für jede Eingabe. -/
theorem verjaehrung_nach_rechtskraft (k : Datum) (rechtskraft entstanden : Datum) :
    Datum.toTag (Datum.plusJahre rechtskraft 1) ≤ verjaehrungRechnerischesEnde (some k) rechtskraft entstanden false := by
  simp only [verjaehrungRechnerischesEnde, Bool.false_eq_true, ↓reduceIte]
  exact Nat.le_max_right _ _

/-- **Satz:** Wird der Schaden am oder nach dem Tag der Rechtskraft bekannt (beide gültig, ab 1600), so gelten die drei Jahre ab Kenntnis: das
    ist dann der spätere der beiden Tage (kein Verbrechen; rechnerisches Ende). -/
theorem verjaehrung_drei_jahre_dominiert (k rechtskraft entstanden : Datum) (hk : k.gueltig = true) (hr : rechtskraft.gueltig = true)
    (hk2000 : 1600 ≤ k.jahr) (hr2000 : 1600 ≤ rechtskraft.jahr) (hle : Datum.le rechtskraft k = true) :
    verjaehrungRechnerischesEnde (some k) rechtskraft entstanden false = Datum.toTag (Datum.plusJahre k 3) := by
  simp only [verjaehrungRechnerischesEnde, Bool.false_eq_true, ↓reduceIte]
  apply Nat.max_eq_left
  have h1 := Datum.plusMonate_mono rechtskraft k 12 hr hk hr2000 hle
  have h2 := Datum.plusMonate_mono_monate k 12 36 hk hk2000 (by omega)
  have e3 : Datum.plusJahre k 3 = Datum.plusMonate k 36 := rfl
  have e1 : Datum.plusJahre rechtskraft 1 = Datum.plusMonate rechtskraft 12 := rfl
  rw [e3, e1]
  omega

/-- **Satz (die Verschiebung kürzt nie):** Das verschobene Ende liegt nicht vor dem rechnerischen (für jede Eingabe, jede Wertung zum Karfreitag). -/
theorem verjaehrungEnde_nie_frueher (w : Wertung) (kenntnis : Option Datum) (rechtskraft entstanden : Datum) (verbrechen : Bool) :
    verjaehrungRechnerischesEnde kenntnis rechtskraft entstanden verbrechen ≤
      (verjaehrungEnde w kenntnis rechtskraft entstanden verbrechen).frueh :=
  Fristende.ende_frueh_nie_frueher Regel.zivilrecht (argKalender w) _

/-- **Beispiel zu `verjaehrung_drei_jahre_dominiert` (beide Seiten der Grenze):** Der Schaden wird am 13. Dezember 2026 bekannt, die
    Eintragung ist am 1. Juni 2026 rechtskräftig: rechnerisches Ende ist Donnerstag, der 13. Dezember 2029 (kein freier Tag). Am 13. Dezember 2029 nicht verjährt, am 14. Dezember
    2029 verjährt. -/
theorem verjaehrung_beispiel_drei_jahre :
    verjaehrungRechnerischesEnde (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false = Datum.toTag ⟨2029, 12, 13⟩ ∧
    verjaehrt .offen (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2029, 12, 13⟩ = .nein ∧
    verjaehrt .offen (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2029, 12, 14⟩ = .ja := by decide +kernel

/-- **Beispiel (ein Jahr nach der Rechtskraft, Ende an einem Samstag, beide Seiten):** Der Schaden wird am 10. Jänner 2026 bekannt, die Eintragung wird erst am 1. Juni
    2029 rechtskräftig (drei Jahre ab Kenntnis wären der 10. Jänner 2029): rechnerisches Ende ist Samstag, der 1. Juni 2030; das Ende rückt auf Montag, den 3. Juni 2030 (RS0017550,
    Art 5 EuFrÜb). Am 3. Juni 2030 nicht verjährt, am 4. Juni 2030 verjährt; am Sonntag, 2. Juni, noch nicht. -/
theorem verjaehrung_beispiel_rechtskraft :
    verjaehrungRechnerischesEnde (some ⟨2026, 1, 10⟩) ⟨2029, 6, 1⟩ ⟨2025, 11, 1⟩ false = Datum.toTag ⟨2030, 6, 1⟩ ∧
    verjaehrt .offen (some ⟨2026, 1, 10⟩) ⟨2029, 6, 1⟩ ⟨2025, 11, 1⟩ false ⟨2030, 6, 1⟩ = .nein ∧
    verjaehrt .offen (some ⟨2026, 1, 10⟩) ⟨2029, 6, 1⟩ ⟨2025, 11, 1⟩ false ⟨2030, 6, 2⟩ = .nein ∧
    verjaehrt .offen (some ⟨2026, 1, 10⟩) ⟨2029, 6, 1⟩ ⟨2025, 11, 1⟩ false ⟨2030, 6, 3⟩ = .nein ∧
    verjaehrt .offen (some ⟨2026, 1, 10⟩) ⟨2029, 6, 1⟩ ⟨2025, 11, 1⟩ false ⟨2030, 6, 4⟩ = .ja := by decide +kernel

/-- **Beispiel (Ende an einem Samstag nach Art 5, Karfreitag):** Wird die Frist nach § 903 Satz 3 ABGB nach seinem Wortlaut gerechnet (nur Sonntag und Feiertag), bliebe der Samstag, 1. Juni 2030,
    das Ende; das Modell rechnet nach der Voreinstellung des Zivilrechts (Art 5), hier Montag, 3. Juni 2030 (`Regel.abgb903` und `Regel.art5` gehen am Samstag auseinander,
    `Fristende.samstag_regeln_unterscheiden`). Fällt das rechnerische Ende auf den Karfreitag (Schaden bekannt am 26. März 2024, drei Jahre: Karfreitag, 26. März 2027), ist
    das Ende bei offener Wertung `Ende.offen` zwischen Karfreitag und Dienstag, 30. März 2027: Ein Tag dazwischen (Samstag, 27. März) ist `offen`, der Tag danach `ja`. -/
theorem verjaehrung_beispiel_samstag :
    verjaehrungEnde .offen (some ⟨2026, 1, 10⟩) ⟨2029, 6, 1⟩ ⟨2025, 11, 1⟩ false = .am (Datum.toTag ⟨2030, 6, 3⟩) ∧
    verjaehrungEnde .offen (some ⟨2024, 3, 26⟩) ⟨2020, 1, 1⟩ ⟨2024, 3, 1⟩ false = .offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩) ∧
    verjaehrt .offen (some ⟨2024, 3, 26⟩) ⟨2020, 1, 1⟩ ⟨2024, 3, 1⟩ false ⟨2027, 3, 26⟩ = .nein ∧
    verjaehrt .offen (some ⟨2024, 3, 26⟩) ⟨2020, 1, 1⟩ ⟨2024, 3, 1⟩ false ⟨2027, 3, 27⟩ = .offen ∧
    verjaehrt .offen (some ⟨2024, 3, 26⟩) ⟨2020, 1, 1⟩ ⟨2024, 3, 1⟩ false ⟨2027, 3, 31⟩ = .ja := by decide +kernel

/-- **Beispiel (zehn Jahre, Satz 3):** Der Schaden ist nie bekannt geworden: rechnerisches Ende zehn Jahre nach Entstehung (Entstehung am 1. Mai 2026: Donnerstag, 1. Mai 2036). Der 1. Mai
    ist Staatsfeiertag, das Ende rückt daher auf Freitag, 2. Mai 2036: Am 2. Mai noch nicht verjährt, am 3. Mai verjährt. Aus einem Verbrechen und bekannt: die spätere Frist (hier die zehn
    Jahre statt der drei). -/
theorem verjaehrung_beispiel_zehn_jahre :
    verjaehrungEnde .offen none ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false = .am (Datum.toTag ⟨2036, 5, 2⟩) ∧
    verjaehrt .offen none ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2036, 5, 2⟩ = .nein ∧
    verjaehrt .offen none ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2036, 5, 3⟩ = .ja ∧
    verjaehrt .offen (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ true ⟨2036, 5, 2⟩ = .nein ∧
    verjaehrt .offen (some ⟨2026, 12, 13⟩) ⟨2026, 6, 1⟩ ⟨2026, 5, 1⟩ false ⟨2036, 5, 2⟩ = .ja := by decide +kernel

/-- Frühjahr 2020: Zustellung am 6. März. Nach § 2 1. COVID-19-JuBG endet die Frist am 15. Mai, nach § 1 (neu ab 1. Mai) am 2. Juni (31. Mai ist Pfingstsonntag); dazwischen `offen`. -/
example :
    einspruchRechtzeitig .offen ⟨2020, 3, 6⟩ ⟨2020, 5, 15⟩ = .ja ∧ einspruchRechtzeitig .offen ⟨2020, 3, 6⟩ ⟨2020, 5, 18⟩ = .offen ∧
    einspruchRechtzeitig .offen ⟨2020, 3, 6⟩ ⟨2020, 6, 2⟩ = .offen ∧ einspruchRechtzeitig .offen ⟨2020, 3, 6⟩ ⟨2020, 6, 3⟩ = .nein := by decide +kernel

end AustrianLawLean.LiegTeilG.Aufforderung
