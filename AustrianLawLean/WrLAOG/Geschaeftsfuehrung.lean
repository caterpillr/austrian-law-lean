import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.Grundlagen.Wertung

/-!
# Wiener Landarbeitsrecht-Organisationsgesetz (Wr. LAOG): Beschlussfähigkeit, Mehrheit und Fristen der Organe

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Wiener Landarbeitsrecht-Organisationsgesetz – Wr. LAOG (Gesetzesnummer 20000667), geltende Fassung am 31. Dezember 2026
(Gesamttext im Zwischenspeicher des Projekts, Abruf 30. Dezember 2026, 21:27). Dokumentnummern der modellierten Paragraphen in der Gesetzesnummer
20000667 (alle seit 11. 11. 2022 in Kraft, außer § 7, dessen Fassung seit 1. 9. 2025 gilt; siehe unten): § 3 (`LWI40015645`), § 4 (`LWI40015646`),
§ 7 (`LWI40017654`), § 9 (`LWI40015651`), § 11 (`LWI40015653`), § 16 (`LWI40015658`), § 19 (`LWI40015661`). Die Vorfassung von § 7 vom 11. 11. 2022
bis 31. 8. 2025 (`LWI40015649`) hat in Abs 2 und 3 denselben Wortlaut; sie unterscheidet sich nur in Abs 5 und 7 („Geheimhaltung“ statt „Verschwiegenheit“).

## Geltungsbeginn

* § 19 Abs 1: „Dieses Gesetz tritt mit Ablauf des Tages seiner Kundmachung in Kraft.“ Das LGBl. für Wien Nr. 49/2022 wurde am 10. November 2022
  kundgemacht; Inkrafttretensdatum im RIS ist der 11. November 2022. Ab diesem Tag rechnet das Modul (`geltungsbeginn`); für frühere Tage gibt jede Wertung `offen` aus (`vorGeltung`). Das
  frühere Recht (Wiener Landarbeitsordnung 1990) ist nicht modelliert.
* § 19 Abs 3: Die beim Inkrafttreten bestellten Organe bleiben bis zur Neubestellung im Amt. Bestellungen prüft das Modul nicht.
* § 19 Abs 5 und 6: Bis zu neuen Verordnungen gelten die Vierte Durchführungsverordnung zur Wiener Landarbeitsordnung (in Teilen) und die
  Wiener Gleichbehandlungskommissionsgesetz-Geschäftsordnung weiter. Beide sind nicht gelesen und nicht modelliert; sie können zusätzliche
  Regeln zum Verfahren enthalten.

## Zitate

* **§ 3 Abs 1:** „Beim Amt der Wiener Landesregierung wird eine Obereinigungskommission eingerichtet. Sie besteht aus der oder dem Vorsitzenden,
  deren oder dessen Stellvertretung und acht Mitgliedern und ebenso vielen Ersatzmitgliedern.“
* **§ 3 Abs 3:** „Wird das Vorschlagsrecht binnen zwei Monaten nach Aufforderung nicht ausgeübt, entscheidet die Landesregierung selbständig.“
* **§ 4 Abs 1:** „Zur Verhandlung und Entscheidung ist die Anwesenheit der bzw. des Vorsitzenden (Stellvertretung) und wenigstens je zweier
  Mitglieder (Ersatzmitglieder) aus der Gruppe der Dienstgeberinnen und Dienstgeber sowie aus der Gruppe der Dienstnehmerinnen und Dienstnehmer
  erforderlich.“
* **§ 4 Abs 2:** „Die Beschlüsse werden mit einfacher Mehrheit der von der oder dem Vorsitzenden und den stimmberechtigten Mitgliedern
  abgegebenen Stimmen gefasst; die oder der Vorsitzende gibt die Stimme zuletzt ab.“
* **§ 7 Abs 2:** „Kommt eine Einigung der Streitteile auf die Person der oder des Vorsitzenden innerhalb von zwei Wochen ab Antragstellung (Abs. 1)
  nicht zustande, so ist sie oder er auf Antrag eines der Streitteile von der oder dem Vorsitzenden der Obereinigungskommission zu bestellen …“
* **§ 9 Abs 1:** „… verhandlungs- und beschlussfähig, wenn sowohl die oder der Vorsitzende als auch von jedem der Streitteile zwei Beisitzerinnen
  oder Beisitzer anwesend sind. … so wird die Verhandlung und Entscheidung nicht gehindert, sofern die oder der Vorsitzende und mindestens eine
  Beisitzerin oder ein Beisitzer anwesend sind.“ (Zweiter Satz: Vertagung wegen unentschuldigten Fernbleibens, dann wieder ein unentschuldigt
  Fernbleibender aus derselben Partei.)
* **§ 7 Abs 3 Satz 2:** „Hat einer der Streitteile binnen zwei Wochen ab Antragstellung (Abs. 1) die Nominierung der Beisitzerinnen oder Beisitzer
  nicht vorgenommen, so hat sie die oder der Vorsitzende der Obereinigungskommission aus der Liste … zu bestellen.“
* **§ 16 Abs 1 Satz 2:** „Eine Einberufung der Kommission hat auch dann zu erfolgen, wenn dies mehr als ein Drittel der Mitglieder oder die
  Anwältin oder der Anwalt für Gleichbehandlungsfragen (Stellvertretung) verlangt.“
* **§ 11 Abs 2 und 5:** Die Gleichbehandlungskommission besteht aus elf Mitgliedern (Vorsitz und je zwei aus fünf Gruppen); die Mitglieder der
  Interessenvertretungen werden „für eine Funktionsdauer von vier Jahren“ bestellt. „Wird das Vorschlagsrecht für sie nicht binnen zwei Monaten
  nach Aufforderung ausgeübt, so ist die Landesregierung dabei an Vorschläge nicht gebunden.“
* **§ 16 Abs 3:** „Die Gleichbehandlungskommission ist beschlussfähig, wenn mehr als die Hälfte der Mitglieder (Ersatzmitglieder) anwesend ist. Für
  Beschlüsse der Kommission ist die Mehrheit der abgegebenen Stimmen erforderlich. Bei Stimmengleichheit gilt die Meinung als angenommen, für die
  die oder der Vorsitzende gestimmt hat.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Lesarten

* **Lesart Ersatzmitglieder (§ 4 Abs 1, § 16 Abs 3):** Ein Ersatzmitglied, das anstelle eines Mitglieds sitzt, zählt wie dieses. Die Eingaben zählen
  besetzte Sitze. „Mitglieder (Ersatzmitglieder)“ in § 16 Abs 3 meint die elf Sitze des § 11 Abs 2.
* **Lesart Anwesenheit (§ 4 Abs 1):** `ja` heißt, dass die erforderliche Anwesenheit gegeben ist. Ladung, Befangenheit (§ 3 Abs 9) und andere
  Mängel eines Beschlusses prüft das Modul nicht.
* **Lesart Gleichstand (§ 4 Abs 2):** Die Stimme des Vorsitzes, der zuletzt stimmt, ist mitgezählt. Stehen dann nicht mehr Ja- als Nein-Stimmen
  gegeneinander, fehlt die einfache Mehrheit, und es gibt keinen Beschluss (`nein`). Einen Stichentscheid wie § 16 Abs 3 nennt § 4 nicht.
* **Lesart Fristbeginn (§ 7 Abs 2 und 3):** Der Tag der Antragstellung zählt nicht mit; die Zweiwochenfrist endet vierzehn Tage später.
* **Lesart zwei Monate (§ 3 Abs 3, § 11 Abs 5):** Die Frist endet am Tag mit derselben Zahl zwei Monate nach der Aufforderung, sonst am letzten Tag
  dieses Monats (`Datum.plusMonate`).
* **Lesart Verschiebung:** Das Wr. LAOG sagt nicht, ob § 33 Abs 2 AVG oder Art 5 EuFrÜb ein Fristende an einem freien Tag verschiebt. Das Modul
  rechnet beide (`endeAvgOderArt5`); wo sie auseinandergehen, ist die Antwort `offen`.

## Befunde

* **Gleichstand.** In der Gleichbehandlungskommission entscheidet bei Stimmengleichheit die Stimme des Vorsitzes (§ 16 Abs 3); in der
  Obereinigungskommission stimmt der Vorsitz zuletzt mit und kann so eine Stimmengleichheit der Mitglieder entscheiden; bleibt es auch mit seiner
  Stimme bei Gleichstand (etwa nach Enthaltungen), kommt kein Beschluss zustande (Lesart, `mehrheitObereinigung`).
* **Schlichtungsstelle.** Regelmäßig braucht sie den Vorsitz und je zwei Beisitzer beider Parteien. Ist die Verhandlung schon einmal wegen
  unentschuldigten Fernbleibens vertagt worden und fehlt wieder ein Beisitzer derselben Partei unentschuldigt, genügen der Vorsitz und ein
  Beisitzer (`schlichtungBeschlussfaehig`).
* **Zwei Wochen mit Folge.** Nach zwei Wochen ab Antragstellung kann ohne Einigung die Bestellung eines Berufsrichters als Vorsitz beantragt
  werden (§ 7 Abs 2), und für eine säumige Partei bestellt der Vorsitz der Obereinigungskommission die Beisitzer (§ 7 Abs 3).

## Rechtsprechung

Die Suche im RIS am 31. Dezember 2026 nach der Norm ‚Wr. LAOG‘ (Vwgh, Vfgh, Lvwg, Justiz) und nach Wortkombinationen zur Wiener
Landarbeitsordnung 1990 ergab keine Treffer: Vwgh mit Obereinigungskommission und mit Schlichtungsstelle, Lvwg mit
Obereinigungskommission, mit ‚Schlichtungsstelle Vorsitzende Einigung zwei Wochen‘ und mit Gleichbehandlungskommission und
‚Stimmengleichheit‘. Die 84 Treffer zu ‚Landarbeitsordnung‘ allein (Vwgh) wurden nicht auf Wien durchgesehen. Die Lesarten sind deshalb
ohne Rechtsprechung getroffen.

## Spannungen

**Wortlautfrage ohne eigenen Rechtssatz:** § 18 Abs 1 Satz 2 nennt für die sonstigen Fachleute „§§ 12 Abs. 2 und 16 Abs. 4“;
§ 12 Abs 2 handelt von der Anwältin oder dem Anwalt für Gleichbehandlungsfragen. Siehe die Fehlerseite zu § 18 Abs 1. § 18
(`LWI40017655`) ist dafür nur ergänzend gelesen; die Berechnungen berührt das nicht.

## Nicht modelliert

* **§§ 1, 2:** Organe und Bestellung der Inspektion.
* **§ 3 Abs 1, 2, 4 bis 9:** Bestellung, Amtsdauer von drei Jahren, Verzicht, Widerruf, Unabhängigkeit, Befangenheit.
* **§ 4 Abs 1 Satz 1 und 2, Abs 2 Satz 1, Abs 3:** Einberufung, Ladung, Los bei Überzahl einer Gruppe, Geschäftsordnung.
* **§§ 5, 6, 10:** Kanzlei, Kosten, Entschädigung. Die Frist von vierzehn Tagen für den Ersatz der Auslagen (§ 6 Abs 2) nennt keine Folge.
* **§ 7 Abs 1, 4 bis 8 und § 8:** Errichtung, Mitteilung, Angelobung, Listen der Beisitzer (die Übermittlung binnen zwei Wochen, § 8 Abs 3, nennt
  keine Folge), Enthebung.
* **§ 9 Abs 1 Satz 3 bis 5, Abs 2 und 3:** Der Vorsitz enthält sich zunächst und stimmt erst in einer erneuten Beschlussfassung mit; Inhalt der
  Entscheidung; ergänzendes Verfahrensrecht.
* **§ 11 Abs 1, 3, 4, 6, 7:** Zusammensetzung, Frauenanteil („soll“), Enthebung.
* **§§ 12 bis 15:** Anwältin oder Anwalt, Gutachten, Prüfung im Einzelfall, Klage samt Hemmung der Verjährung (§ 14 Abs 4), Berichtspflicht. Die
  Befassung binnen eines Monats (§ 12 Abs 5) nennt keine Folge.
* **§ 16 Abs 1 Satz 1, Abs 2, 4 bis 6, §§ 17, 18:** Einberufung nach Bedarf, Ladung, Fachleute, Ausschüsse, Ehrenamt, Geheimhaltung.

* @nicht-modelliert 20000667/p3/abs1/satz1: Einrichtung der Kommission.
* @nicht-modelliert 20000667/p3/abs2/satz1, 20000667/p3/abs2/satz2, 20000667/p3/abs2/satz4, 20000667/p3/abs2/satz5, 20000667/p3/abs4/satz1, 20000667/p3/abs4/satz2, 20000667/p3/abs5/satz1, 20000667/p3/abs5/satz2, 20000667/p3/abs5/satz3, 20000667/p3/abs5/satz4, 20000667/p3/abs6, 20000667/p3/abs7, 20000667/p3/abs8: Bestellung, Amtsdauer, Vertretung und Ende des Amtes; die Eingaben zählen besetzte Sitze.
* @nicht-modelliert 20000667/p3/abs9: Befangenheit nach § 7 AVG; eine Wertungsfrage des Einzelfalls.
* @nicht-modelliert 20000667/p4@LWI40015646/abs1/satz1, 20000667/p4@LWI40015646/abs1/satz2, 20000667/p4@LWI40015646/abs2/satz1, 20000667/p4@LWI40015646/abs3: Einberufung, Ladung, Losentscheid bei Überzahl und Geschäftsordnung.
* @nicht-modelliert 20000667/p7@LWI40017654/abs1/satz1, 20000667/p7@LWI40017654/abs1/satz2, 20000667/p7@LWI40017654/abs2/satz2, 20000667/p7@LWI40017654/abs4/satz1, 20000667/p7@LWI40017654/abs4/satz2, 20000667/p7@LWI40017654/abs4/satz3, 20000667/p7@LWI40017654/abs5/satz1, 20000667/p7@LWI40017654/abs5/satz2, 20000667/p7@LWI40017654/abs6, 20000667/p7@LWI40017654/abs7/satz1, 20000667/p7@LWI40017654/abs7/satz2, 20000667/p7@LWI40017654/abs8: Errichtung, Mitteilungen, Gelöbnis, Unabhängigkeit, Auskünfte und Enthebung; keine Frist mit eigener Folge und keine Mehrheit.
* @nicht-modelliert 20000667/p9@LWI40015651/abs1/satz3, 20000667/p9@LWI40015651/abs1/satz4, 20000667/p9@LWI40015651/abs1/satz5: Ablauf der Abstimmung in zwei Durchgängen.
* @nicht-modelliert 20000667/p9@LWI40015651/abs2/satz1, 20000667/p9@LWI40015651/abs2/satz2, 20000667/p9@LWI40015651/abs2/satz3, 20000667/p9@LWI40015651/abs3: Inhalt und Wirkung der Entscheidung und ergänzendes Verfahrensrecht.
* @nicht-modelliert 20000667/p11/abs1, 20000667/p11/abs2/satz2, 20000667/p11/abs3/satz1, 20000667/p11/abs3/z1, 20000667/p11/abs3/z2, 20000667/p11/abs3/z3, 20000667/p11/abs3/z5, 20000667/p11/abs4, 20000667/p11/abs5/satz1, 20000667/p11/abs5/satz3, 20000667/p11/abs6/satz1, 20000667/p11/abs6/satz2, 20000667/p11/abs7: Errichtung, Zusammensetzung, Funktionsdauer, Frauenanteil und Enthebung.
* @nicht-modelliert 20000667/p16/abs1/satz1, 20000667/p16/abs2, 20000667/p16/abs4/satz1, 20000667/p16/abs4/satz2, 20000667/p16/abs4/satz3, 20000667/p16/abs5, 20000667/p16/abs6: Einberufung nach Bedarf, Ladung, Fachleute, Kanzlei und Geschäftsordnung.
* @nicht-modelliert 20000667/p19/abs2, 20000667/p19/abs3, 20000667/p19/abs4, 20000667/p19/abs5, 20000667/p19/abs6: Außerkrafttreten und Übergang (siehe Geltungsbeginn).

-/
-- Modultabelle: §§ 3, 4, 7, 9, 11, 16 Wr. LAOG (Obereinigungs-, Schlichtungs- und Gleichbehandlungskommission: Beschlussfähigkeit, Mehrheit, Fristen) | `wrlaog_quorum_gdw`, `wrlaog_mehrheit_ungleich_vorsitz_egal`

namespace AustrianLawLean.WrLAOG.Geschaeftsfuehrung

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende endeAvgOderArt5)

/-- Erster Tag der Geltung (§ 19 Abs 1; Inkrafttretensdatum im RIS).
    @key 20000667/p19/abs1 -/
def geltungsbeginn : Datum := ⟨2022, 11, 11⟩

/-- Liegt der Tag vor dem Geltungsbeginn? Dann gibt jede Wertung dieses Moduls `offen` aus. -/
def vorGeltung (tag : Datum) : Bool := Datum.lt tag geltungsbeginn

/-- Die Gleichbehandlungskommission hat elf Sitze (§ 11 Abs 2 und 3: Vorsitz und je zwei aus fünf Gruppen). -/
def gleichbehandlungSitze : Nat := 11

/-- § 4 Abs 1 (Obereinigungskommission): Vorsitz oder Stellvertretung und je wenigstens zwei Personen aus der Gruppe der Dienstgeber und der
Dienstnehmer. Jede Gruppe hat vier Sitze (§ 3, zweiter Absatz mit der Nummer 2); mehr Anwesende sind unmögliche Eingaben (`offen`).
    @key 20000667/p4@LWI40015646/abs1/satz3, 20000667/p3/abs2/satz3 -/
def obereinigungBeschlussfaehig (sitzung : Datum) (vorsitzAnwesend : Bool) (dienstgeber dienstnehmer : Nat) : Wertung :=
  if vorGeltung sitzung then .offen
  else if 4 < dienstgeber || 4 < dienstnehmer then .offen
  else if vorsitzAnwesend && decide (2 ≤ dienstgeber) && decide (2 ≤ dienstnehmer) then .ja else .nein

/-- § 4 Abs 2 Satz 2 (Obereinigungskommission): einfache Mehrheit der abgegebenen Stimmen; ohne sie kein Beschluss. `ja` und `nein` zählen auch
die Stimme des Vorsitzes, die zuletzt abgegeben wird. Stimmen können höchstens
der Vorsitz und acht Mitglieder abgeben (§ 3 Abs 1); mehr sind unmögliche Eingaben (`offen`).
    @key 20000667/p4@LWI40015646/abs2/satz2, 20000667/p3/abs1/satz2 -/
def mehrheitObereinigung (sitzung : Datum) (ja nein : Nat) : Wertung :=
  if vorGeltung sitzung then .offen
  else if 9 < ja + nein then .offen
  else if nein < ja then .ja else .nein

/-- § 9 Abs 1 Satz 1 und 2 (Schlichtungsstelle): Vorsitz und je zwei Beisitzer jeder Partei. `wiederholtesFernbleiben` heißt: Die Verhandlung war
schon einmal wegen unentschuldigten Fernbleibens vertagt, und in der fortgesetzten fehlt wieder ein Beisitzer derselben Partei unentschuldigt;
dann genügen der Vorsitz und mindestens ein Beisitzer. Jede Partei hat zwei Beisitzer (§ 7 Abs 3); mehr sind unmögliche Eingaben (`offen`).
    @key 20000667/p9@LWI40015651/abs1/satz1, 20000667/p9@LWI40015651/abs1/satz2, 20000667/p7@LWI40017654/abs3/satz1, 20000667/p7@LWI40017654/abs2/satz1 -/
def schlichtungBeschlussfaehig (sitzung : Datum) (vorsitzAnwesend : Bool) (partei1 partei2 : Nat) (wiederholtesFernbleiben : Bool) :
    Wertung :=
  if vorGeltung sitzung then .offen
  else if 2 < partei1 || 2 < partei2 then .offen
  else if vorsitzAnwesend && decide (2 ≤ partei1) && decide (2 ≤ partei2) then .ja
  else if wiederholtesFernbleiben && vorsitzAnwesend && decide (1 ≤ partei1 + partei2) then .ja
  else .nein

/-- § 16 Abs 3 Satz 1 (Gleichbehandlungskommission): mehr als die Hälfte der elf Sitze. Mehr als elf Anwesende sind unmögliche Eingaben.
    @key 20000667/p16/abs3/satz1, 20000667/p11/abs2/satz1 -/
def gleichbehandlungBeschlussfaehig (sitzung : Datum) (anwesend : Nat) : Wertung :=
  if vorGeltung sitzung then .offen
  else if gleichbehandlungSitze < anwesend then .offen
  else if gleichbehandlungSitze < 2 * anwesend then .ja
  else .nein

/-- § 16 Abs 3 Satz 2 und 3: Mehrheit der abgegebenen Stimmen; bei Stimmengleichheit gilt die Meinung, für die der Vorsitz gestimmt hat.
`vorsitzDafuer` sagt, ob das die Stimme für den Antrag war (`offen`: nicht festgestellt). Ohne abgegebene Stimme gibt es keinen Beschluss.
    @key 20000667/p16/abs3/satz2, 20000667/p16/abs3/satz3 -/
def mehrheitGleichbehandlung (sitzung : Datum) (ja nein : Nat) (vorsitzDafuer : Wertung) : Wertung :=
  if vorGeltung sitzung then .offen
  else if gleichbehandlungSitze < ja + nein then .offen
  else if ja + nein = 0 then .nein
  else if nein < ja then .ja else if ja < nein then .nein else vorsitzDafuer

/-- § 16 Abs 1 Satz 2: Muss die Gleichbehandlungskommission auf Verlangen einberufen werden? `ja`, wenn mehr als ein Drittel der elf Mitglieder
oder die Anwältin oder der Anwalt es verlangt. Sonst `offen`: Die Einberufung nach Bedarf (Satz 1) bleibt möglich.
    @key 20000667/p16/abs1/satz2 -/
def einberufungPflicht (sitzung : Datum) (verlangendeMitglieder : Nat) (anwaltVerlangt : Bool) : Wertung :=
  if vorGeltung sitzung then .offen
  else if anwaltVerlangt then .ja
  else if gleichbehandlungSitze < verlangendeMitglieder then .offen
  else if gleichbehandlungSitze < 3 * verlangendeMitglieder then .ja
  else .offen

/-- Ende der Zweiwochenfrist ab Antragstellung (§ 7 Abs 2 und 3). Reine Kalenderrechnung. -/
def zweiwochenfrist (antrag : Datum) : Ende :=
  endeAvgOderArt5 (antrag.plusTage 14)

/-- § 7 Abs 2 Satz 3: Ist die Einigung über den Vorsitz am Tag `einigung` innerhalb der zwei Wochen zustande gekommen? Bei `nein` bestellt der
Vorsitz der Obereinigungskommission auf Antrag eines Streitteils eine Berufsrichterin oder einen Berufsrichter.
    @key 20000667/p7@LWI40017654/abs2/satz3 -/
def einigungRechtzeitig (antrag einigung : Datum) : Wertung :=
  if vorGeltung antrag then .offen else (zweiwochenfrist antrag).rechtzeitig einigung.toTag

/-- § 7 Abs 3 Satz 2: Hat der Streitteil seine Beisitzer am Tag `nominierung` rechtzeitig namhaft gemacht? Bei `nein` bestellt sie der Vorsitz der
Obereinigungskommission aus der Liste.
    @key 20000667/p7@LWI40017654/abs3/satz2 -/
def nominierungRechtzeitig (antrag nominierung : Datum) : Wertung :=
  if vorGeltung antrag then .offen else (zweiwochenfrist antrag).rechtzeitig nominierung.toTag

/-- Ende der Frist von zwei Monaten nach der Aufforderung (§ 3 Abs 3, § 11 Abs 5). Reine Kalenderrechnung. -/
def vorschlagsfrist (aufforderung : Datum) : Ende :=
  endeAvgOderArt5 (aufforderung.plusMonate 2)

/-- § 3 Abs 3 und § 11 Abs 5: Ist der Vorschlag am Tag `eingang` innerhalb der Frist erstattet? Bei `nein` entscheidet die Landesregierung
selbständig (§ 3) beziehungsweise ist an Vorschläge nicht gebunden (§ 11).
    @key 20000667/p3/abs3, 20000667/p11/abs5/satz2 -/
def vorschlagRechtzeitig (aufforderung eingang : Datum) : Wertung :=
  if vorGeltung aufforderung then .offen else (vorschlagsfrist aufforderung).rechtzeitig eingang.toTag

/-! ## Beispiele und Sätze -/

/-- Für jeden Tag vor dem Geltungsbeginn ist jede Wertung des Moduls `offen`, gleich wie die übrigen Eingaben lauten. -/
theorem wrlaog_vor_geltung_offen (t x : Datum) (h : vorGeltung t = true) (v f : Bool) (a b : Nat) (w : Wertung) :
    obereinigungBeschlussfaehig t v a b = .offen ∧ mehrheitObereinigung t a b = .offen ∧
      schlichtungBeschlussfaehig t v a b f = .offen ∧ gleichbehandlungBeschlussfaehig t a = .offen ∧
      mehrheitGleichbehandlung t a b w = .offen ∧ einberufungPflicht t a v = .offen ∧ einigungRechtzeitig t x = .offen ∧
      nominierungRechtzeitig t x = .offen ∧ vorschlagRechtzeitig t x = .offen := by
  simp [obereinigungBeschlussfaehig, mehrheitObereinigung, schlichtungBeschlussfaehig, gleichbehandlungBeschlussfaehig,
    mehrheitGleichbehandlung, einberufungPflicht, einigungRechtzeitig, nominierungRechtzeitig, vorschlagRechtzeitig, h]

example : obereinigungBeschlussfaehig ⟨2022, 11, 10⟩ true 2 2 = .offen ∧
    obereinigungBeschlussfaehig ⟨2022, 11, 11⟩ true 2 2 = .ja := by
  decide

/-- Obereinigungskommission bei möglichen Eingaben: beschlussfähig genau dann, wenn der Vorsitz und je zwei beider Gruppen da sind. -/
theorem wrlaog_quorum_gdw (t : Datum) (ht : vorGeltung t = false) (v : Bool) (d n : Nat) (hd : d ≤ 4) (hn : n ≤ 4) :
    obereinigungBeschlussfaehig t v d n = .ja ↔ v = true ∧ 2 ≤ d ∧ 2 ≤ n := by
  have hd' : ¬ 4 < d := by omega
  have hn' : ¬ 4 < n := by omega
  cases v <;> simp [obereinigungBeschlussfaehig, ht, hd', hn']

example : obereinigungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 2 = .ja ∧ obereinigungBeschlussfaehig ⟨2026, 12, 31⟩ true 1 4 = .nein ∧
    obereinigungBeschlussfaehig ⟨2026, 12, 31⟩ true 4 1 = .nein ∧ obereinigungBeschlussfaehig ⟨2026, 12, 31⟩ false 4 4 = .nein ∧
    obereinigungBeschlussfaehig ⟨2026, 12, 31⟩ true 5 4 = .offen := by
  decide

/-- Die Schlichtungsstelle ist ohne Vorsitz nie beschlussfähig. -/
theorem wrlaog_schlichtung_ohne_vorsitz (t : Datum) (p q : Nat) (f : Bool) :
    schlichtungBeschlussfaehig t false p q f ≠ .ja := by
  unfold schlichtungBeschlussfaehig
  split
  · decide
  · split <;> simp

example : schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 1 true = .ja ∧
    schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 1 false = .nein ∧
    schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 2 2 false = .ja ∧
    schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 0 0 true = .nein ∧
    schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ false 2 2 true = .nein ∧
    schlichtungBeschlussfaehig ⟨2026, 12, 31⟩ true 3 2 false = .offen := by
  decide

/-- Gibt es keine Stimmengleichheit, ändert die Stimme des Vorsitzes nichts am Ergebnis. -/
theorem wrlaog_mehrheit_ungleich_vorsitz_egal (t : Datum) (ja nein : Nat) (v w : Wertung) (h : ja ≠ nein) :
    mehrheitGleichbehandlung t ja nein v = mehrheitGleichbehandlung t ja nein w := by
  unfold mehrheitGleichbehandlung
  by_cases h1 : nein < ja
  · simp [h1]
  · have h2 : ja < nein := by omega
    simp [h1, h2]

example : mehrheitGleichbehandlung ⟨2026, 12, 31⟩ 6 5 .nein = mehrheitGleichbehandlung ⟨2026, 12, 31⟩ 6 5 .ja :=
  wrlaog_mehrheit_ungleich_vorsitz_egal _ 6 5 _ _ (by decide)

example : mehrheitGleichbehandlung ⟨2026, 12, 31⟩ 5 5 .ja = .ja ∧ mehrheitGleichbehandlung ⟨2026, 12, 31⟩ 5 5 .nein = .nein ∧
    mehrheitGleichbehandlung ⟨2026, 12, 31⟩ 5 5 .offen = .offen ∧ mehrheitGleichbehandlung ⟨2026, 12, 31⟩ 0 0 .ja = .nein ∧
    mehrheitGleichbehandlung ⟨2026, 12, 31⟩ 6 6 .ja = .offen ∧ mehrheitObereinigung ⟨2026, 12, 31⟩ 3 3 = .nein ∧
    mehrheitObereinigung ⟨2026, 12, 31⟩ 4 3 = .ja ∧ mehrheitObereinigung ⟨2026, 12, 31⟩ 2 3 = .nein ∧
    mehrheitObereinigung ⟨2026, 12, 31⟩ 6 4 = .offen := by
  decide

example : gleichbehandlungBeschlussfaehig ⟨2026, 12, 31⟩ 5 = .nein ∧ gleichbehandlungBeschlussfaehig ⟨2026, 12, 31⟩ 6 = .ja ∧
    gleichbehandlungBeschlussfaehig ⟨2026, 12, 31⟩ 11 = .ja ∧ gleichbehandlungBeschlussfaehig ⟨2026, 12, 31⟩ 12 = .offen := by
  decide

/-- Mehr als ein Drittel von elf sind mindestens vier. -/
example : einberufungPflicht ⟨2026, 12, 31⟩ 3 false = .offen ∧ einberufungPflicht ⟨2026, 12, 31⟩ 4 false = .ja ∧
    einberufungPflicht ⟨2026, 12, 31⟩ 0 true = .ja ∧ einberufungPflicht ⟨2026, 12, 31⟩ 12 false = .offen := by
  decide

/-- Antrag am Montag, 2. März 2026: Die zwei Wochen enden am Montag, 16. März. -/
example : einigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ einigungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    nominierungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 16⟩ = .ja ∧ nominierungRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 3, 17⟩ = .nein ∧
    einigungRechtzeitig ⟨2022, 11, 10⟩ ⟨2022, 11, 11⟩ = .offen := by
  decide

/-- Ende an einem Sonntag (15. März 2026): beide Regeln rücken auf Montag, 16. März. -/
example : zweiwochenfrist ⟨2026, 3, 1⟩ = .am (⟨2026, 3, 16⟩ : Datum).toTag := by
  decide

/-- Ende am Karfreitag (3. April 2026): zwischen dem 3. und dem 7. April. -/
example : zweiwochenfrist ⟨2026, 3, 20⟩ = .offen (⟨2026, 4, 3⟩ : Datum).toTag (⟨2026, 4, 7⟩ : Datum).toTag := by
  decide

/-- Aufforderung am 2. März 2026: zwei Monate enden am Samstag, 2. Mai, also am Montag, 4. Mai. -/
example : vorschlagRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 4⟩ = .ja ∧ vorschlagRechtzeitig ⟨2026, 3, 2⟩ ⟨2026, 5, 5⟩ = .nein := by
  decide

/-- Monatsende: ab dem 31. August 2026 bis Samstag, 31. Oktober, also Montag, 2. November; ab dem 31. Dezember 2026 bis Sonntag, 28. Februar 2027,
also Montag, 1. März. -/
example : vorschlagsfrist ⟨2026, 8, 31⟩ = .am (⟨2026, 11, 2⟩ : Datum).toTag ∧
    vorschlagsfrist ⟨2026, 12, 31⟩ = .am (⟨2027, 3, 1⟩ : Datum).toTag := by
  decide

end AustrianLawLean.WrLAOG.Geschaeftsfuehrung
