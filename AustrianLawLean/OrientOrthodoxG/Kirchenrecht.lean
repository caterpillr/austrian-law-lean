import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.EvKircheG.Rechtspersoenlichkeit

/-!
# Orientalisch-orthodoxes Kirchengesetz (Bund, Gesetzesnummer 20002664): Kommission, Verfassung, Anzeigen, Bestellung, Gemeinden (§§ 2, 4, 5, 6)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Orientalisch-orthodoxes Kirchengesetz (Gesetzesnummer 20002664), Stand 29. Dezember 2026. Die Stammfassung gilt
seit 26. April 2003 (RIS-Tabelle). Der Tag des Inkrafttretens ist eine Eingabe (`inkraft`): der Text enthält dazu keinen Paragraphen.
Dokumentnummern (RIS-Tabelle): § 2 `NOR40040442`, § 4 `NOR40040444`, § 5 `NOR40040445`, § 6 `NOR40040446`.

Zitate (wörtlich, RIS):
* § 2 Abs 3: „hat ihre Beschlüsse einstimmig zu fassen.“
* § 4 Abs 1: „um die Wirksamkeit für den staatlichen Bereich sicherzustellen, zu ersehen sein“ (Z 1 bis 6)
* § 4 Abs 2 Schlussteil: „unterliegen der Genehmigung“
* § 5 Abs 1: „innerhalb Monatsfrist“
* § 5 Abs 2: „können für den staatlichen Bereich nicht als vertretungsbefugte Organe bestellt werden.“
* § 5 Abs 4: „mit Beginn des auf den Tag des Einlangens der Anzeige (Abs. 1 Z 1und 2) folgenden Tages wirksam.“
* § 6 Abs 2: „mit dem Tag des Einlangens der vom vertretungsbefugten Organ der Kirche ausgefertigten Anzeige“

Rechtsprechung (RIS-Suche nach ‚orientalisch-orthodoxe Kirche‘, 29. Dezember 2026): VwGH und OGH ohne Treffer; VfGH drei Treffer
(B 1214/09, B 1581/09, B 516/09: Verfahren von Aleviten, Mennoniten und Adventisten, das Gesetz nur zur Anerkennung). Sie widersprechen
dem Modell nicht.

Lesarten des Modells:
* **Einstimmig** (§ 2 Abs 3): Eine Gegenstimme verhindert den Beschluss (`nein`). Abwesende zählen weder als Zustimmung noch
  als Gegenstimme; ohne alle Zustimmungen ist der Ausgang `offen`. Die Zahl der Mitglieder ist Eingabe (§ 1 und § 2 Abs 1: je zwei Vertreter
  der drei anerkannten Kirchen).
* **Monatsfrist** (§ 5 Abs 1): der gleiche Tag im nächsten Monat (Lesart, wie `Datum.plusMonate` zählt). Eine Verschiebung eines Fristendes
  (§ 33 Abs 2 AVG) ist nicht modelliert; nach dem Tag gibt das Modell `offen`, nicht `nein`. Eine verspätete Anzeige nennt keine Rechtsfolge.
* **Verurteilung nach § 5 Abs 2**: „mehr als einjährigen Freiheitsstrafe“ heißt mehr als zwölf Monate, oder zwölf Monate und mindestens ein
  Tag (Lesart). Die Sperre hängt an der Tilgung (Tilgungsgesetz nicht geprüft): ist eine Verurteilung getilgt oder nicht sicher getilgt, ist
  es `offen`. Jedes Urteil wird für sich beurteilt; zwei Urteile im Verhältnis von Vorurteil und Zusatzstrafe werden nicht
  zusammengerechnet.
* **Folgetag** (§ 5 Abs 4): Die Bestellung wirkt frühestens ab dem Tag nach dem Einlangen. Ob sie wirkt, hängt zusätzlich von Sperre und
  Ablehnung ab, die das Datum nicht entscheidet.
* **Ablehnung** (§ 5 Abs 5): Die Aufforderung mit Nachfrist geht der Ablehnung voraus, außer sie ist offenbar aussichtslos; die Ablehnung ist geboten, wenn die Nachfrist fruchtlos
  verstreicht oder die Aufforderung offenbar aussichtslos ist. Ob ein Mangel schwer wiegt und ob die Aufforderung aussichtslos ist, sind Wertungen.
* **Satzung der Kirchengemeinde** (§ 6 Abs 2 Satz 2, § 4 Abs 2): Eine abgelehnte oder nicht ausgefertigte Anzeige wirkt nicht (`nein`). Fehlt die
  Satzung oder ist sie nicht genehmigt, sagt der Text nicht, ob die Wirkung mit dem Einlangen trotzdem eintritt (§ 5 Abs 5 sieht Nachfrist
  und Ablehnung vor): `offen`.
* **Genehmigung trotz Lücke:** Fehlt ein Pflichtinhalt, ist die Wirksamkeit nicht sichergestellt (`nein`); wurde dennoch genehmigt, sagt der
  Text nicht, ob der Bescheid wirkt (`offen`).
* **Vor 26. April 2003** geben die Funktionen zur Gemeindeanzeige `offen`.

## Geltungsbeginn

Das Gesetz trat mit der Stammfassung aus dem Jahr 2003 in Kraft (RIS-Tabelle). Es enthält keinen Paragraphen zum Wirksamkeitsbeginn;
der Tag wird als Eingabe `inkraft` geführt. § 6 Abs 1 gilt für die Kirchengemeinden, die im Zeitpunkt des Inkrafttretens bestehen.

## Befunde

* Ein Pflichtinhalt, der fehlt, macht Verfassung oder Satzung nicht schon durch die Genehmigung wirksam (`oo_verfassung_luecke`).
* Die Ablehnung einer Anzeige verlangt vorher die Nachfrist, außer die Aufforderung ist offenbar aussichtslos.
* Ein Rechtssatzsatz ist nicht möglich: Zu §§ 2, 4, 5 und 6 wurde keine Entscheidung gefunden.

## Nicht modelliert

* **§ 1** (Armenisch-apostolische und Syrisch-orthodoxe Kirche als Körperschaften des öffentlichen Rechts, Koptisch-orthodoxe Kirche als
  anerkannte Kirche): Aufzählung; die Anerkennung nach Artikel 15 StGG ist nicht geprüft.
* **§ 2 Abs 1 und 2** (Zusammensetzung der Kommission, Koordination des Religionsunterrichts, Begutachtungsrecht, Stellungnahme vor einer weiteren
  Anerkennung): keine Frist und keine Rechtsfolge, die man berechnen könnte.
* **§ 3** (sinngemäße Geltung der §§ 9, 10, 11, 12, 16, 17 bis 19 des Evangelischen Gesetzes 10009255): Verweisnorm, deren Ziele hier nicht
  modelliert sind; § 3 Abs 3 (Beiträge, freie Verfügung) hat keine Frist und keine Rechtsfolge.
* **§ 4 Abs 2 Satz 1** (Name, Grenzen, Vorstand, Rechte, Mittel, Satzungsänderung der Kirchengemeinde): als Tatsachen in der Struktur `Satzung`
  geführt, nicht im Einzelnen geprüft.
* **§ 5 Abs 3** (Beurkundung durch das Bundesministerium): verwaltungsrechtlicher Vorgang ohne Rechtsfolge für Personen.
* **§ 6 Abs 4** (Kundmachung der Kirchengemeinden im Bundesgesetzblatt): nur deklaratorisch; die Wirkung knüpft an Abs 1 und 2.
* **§ 7** (Auskunft über Anschrift und Vertreter): Auskunftspflicht ohne Rechtsfolge für Personen.
* **§ 8** (Vollziehung; Zuständigkeit anderer Bundesminister für § 3): Zuständigkeitsregel ohne Berechnung.
-/
-- Modultabelle: §§ 2, 4, 5, 6 Orientalisch-orthodoxes Kirchengesetz (Kommission, Verfassung, Anzeigen, Gemeinden) | `oo_verfassung_luecke`, `oo_abgelehnt_keine_gemeinde`

namespace AustrianLawLean.OrientOrthodoxG.Kirchenrecht

open AustrianLawLean.Grundlagen

/-- § 2 Abs 3 (einstimmig): `mitglieder` ist die Zahl der Mitglieder der Kommission (je zwei Vertreter der anerkannten Kirchen).
`none`, wenn mehr Stimmen abgegeben sind als Mitglieder (unmögliche Eingabe). `nein` bei einer Gegenstimme. `ja` nur, wenn alle
Mitglieder zustimmen. Sonst `offen` (Abwesende sind nicht geregelt). -/
def kommissionEinstimmig (mitglieder zustimmung gegenstimmen : Nat) : Option Wertung.Wertung :=
  if zustimmung + gegenstimmen > mitglieder then none
  else if 0 < gegenstimmen then some .nein
  else if zustimmung = mitglieder ∧ 0 < mitglieder then some .ja
  else some .offen

/-- Die Pflichtinhalte der Verfassung nach § 4 Abs 1 Z 1 bis 6 (Tatsachen, je Pflichtfeld ohne Voreinstellung). -/
structure Verfassung where
  /-- Z 1: Sitz und die vertretungsbefugten Organe. -/
  sitzUndOrgane : Bool
  /-- Z 2: welcher geistlichen Jurisdiktion die Kirche untersteht. -/
  jurisdiktion : Bool
  /-- Z 3: Bestimmungen über Erwerb und Verlust der Mitgliedschaft, wonach die Kirchenzugehörigkeit klar bestimmbar ist. -/
  mitgliedschaft : Bool
  /-- Z 4: Rechte und Pflichten der Mitglieder. -/
  rechteUndPflichten : Bool
  /-- Z 5: Art der Bestellung der Organe und ihr Wirkungskreis. -/
  bestellung : Bool
  /-- Z 6: Vorschriften über allfällige Änderungen der Verfassung. -/
  aenderung : Bool

/-- Alle sechs Pflichtinhalte sind vorhanden. -/
def Verfassung.vollstaendig (v : Verfassung) : Bool :=
  v.sitzUndOrgane && v.jurisdiktion && v.mitgliedschaft && v.rechteUndPflichten && v.bestellung && v.aenderung

/-- § 4 Abs 1 mit dem Schlussteil: Die Verfassung unterliegt der Genehmigung. Fehlt ein Pflichtinhalt, ist die Wirksamkeit für den
staatlichen Bereich nicht sichergestellt: `nein` (notwendige Bedingung; wurde trotzdem genehmigt, `offen`). Sonst entscheidet die
Genehmigung (Eingabe). -/
def verfassungWirksam (v : Verfassung) (genehmigung : Wertung.Wertung) : Wertung.Wertung :=
  if v.vollstaendig then genehmigung else if genehmigung = .ja then .offen else .nein

/-- Die Pflichtinhalte der Satzung einer Kirchengemeinde nach § 4 Abs 2 Z 1 bis 6 (Tatsachen). Z 1 hat zwei Teile: die Zugehörigkeit
zu einer anerkannten Kirche und die Unterscheidbarkeit vom Namen einer schon bestehenden Gemeinde. -/
structure Satzung where
  /-- Z 1 (erster Teil): der Name bringt die Zugehörigkeit zu einer anerkannten Kirche zum Ausdruck. -/
  namensZugehoerigkeit : Bool
  /-- Z 1 (zweiter Teil): der Name unterscheidet sich vom Namen einer bestehenden Kirchengemeinde. -/
  namensUnterscheidbar : Bool
  /-- Z 2: örtliche Grenzen des Gebiets. -/
  grenzen : Bool
  /-- Z 3: Bestellung und Aufgaben des Vorstands. -/
  vorstand : Bool
  /-- Z 4: Rechte und Pflichten der Mitglieder, insbesondere die Wahlrechte. -/
  rechteUndPflichten : Bool
  /-- Z 5: Aufbringung der Mittel. -/
  mittel : Bool
  /-- Z 6: Verfahren bei Änderung der Satzung. -/
  aenderung : Bool

/-- Alle Pflichtinhalte der Satzung sind vorhanden. -/
def Satzung.vollstaendig (s : Satzung) : Bool :=
  s.namensZugehoerigkeit && s.namensUnterscheidbar && s.grenzen && s.vorstand && s.rechteUndPflichten && s.mittel && s.aenderung

/-- § 4 Abs 2 mit dem Schlussteil (Genehmigung): wie bei der Verfassung. -/
def satzungWirksam (s : Satzung) (genehmigung : Wertung.Wertung) : Wertung.Wertung :=
  if s.vollstaendig then genehmigung else if genehmigung = .ja then .offen else .nein

/-- § 5 Abs 1 Z 1 und Z 2: Die Anzeige ist innerhalb Monatsfrist zu erstatten. `ereignis` ist das Inkrafttreten (Z 1) oder die
Veränderung (Z 2). Frist: gleicher Tag im nächsten Monat (Lesart). Danach `offen`, denn eine Verschiebung ist nicht geregelt. -/
def anzeigeRechtzeitig (ereignis einlangen : Datum) : Wertung.Wertung :=
  if Datum.le einlangen (Datum.plusMonate ereignis 1) then .ja else .offen

/-- Eine rechtskräftige Verurteilung im Sinne des § 5 Abs 2 (Tatsachen; die Freiheitsstrafe in Monaten und Tagen).
`getilgt`: Tilgung nach dem Tilgungsgesetz (Wertung; nicht geprüft). -/
structure Urteil where
  /-- Die Straftat wurde mit Vorsatz begangen. -/
  vorsatz : Bool
  /-- Die Verurteilung ist rechtskräftig. -/
  rechtskraeftig : Bool
  /-- Freiheitsstrafe: Monate. -/
  monate : Nat
  /-- Freiheitsstrafe: zusätzliche Tage. -/
  tage : Nat
  /-- Ist die Verurteilung getilgt? -/
  getilgt : Wertung.Wertung

/-- Eine mehr als einjährige Freiheitsstrafe (Wortlaut „mehr als einjährigen Freiheitsstrafe“): mehr als zwölf Monate, oder zwölf Monate und mindestens ein Tag (Lesart). -/
def Urteil.mehrAlsEinJahr (u : Urteil) : Bool :=
  decide (12 < u.monate ∨ (u.monate = 12 ∧ 0 < u.tage))

/-- Ein Urteil sperrt nach § 5 Abs 2, wenn es rechtskräftig, mit Vorsatz und zu mehr als einem Jahr ergangen ist.
Dann: `nein` bei nicht getilgter Verurteilung, sonst `offen`. Ohne sperrendes Urteil: `ja` (keine Sperre nach Abs 2). -/
def urteilSperre (u : Urteil) : Wertung.Wertung :=
  if u.rechtskraeftig && u.vorsatz && u.mehrAlsEinJahr then
    (match u.getilgt with
     | .nein => .nein
     | _ => .offen)
  else .ja

/-- § 5 Abs 2 über alle Verurteilungen einer Person: `nein`, wenn eine nicht getilgte Verurteilung sperrt; `ja` nur, wenn keine sperrt;
sonst `offen`. -/
def keineSperreAbs2 (urteile : List Urteil) : Wertung.Wertung :=
  urteile.foldl (fun acc u => Wertung.Wertung.und acc (urteilSperre u)) .ja

/-- § 5 Abs 4: Die Bestellung wirkt für den staatlichen Bereich vom Tag nach dem Einlangen an. Frühestens wirksam ist sie ab dem
Folgetag: `ja`, wenn `heute` dieser Folgetag oder später ist; am Tag des Einlangens selbst `nein`. Ob sie tatsächlich wirkt, hängt
außerdem von der Sperre (§ 5 Abs 2) und von der Ablehnung (§ 5 Abs 5) ab; beides ist hier nicht verbunden. -/
def bestellungFruehestens (einlangen heute : Datum) : Wertung.Wertung :=
  if Datum.le (Datum.plusTage einlangen 1) heute then .ja else .nein

/-- § 5 Abs 4 an einem Beispiel: am Tag des Einlangens `nein`, am Folgetag `ja`. -/
theorem oo_bestellung_folgetag :
    bestellungFruehestens ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ = .nein ∧ bestellungFruehestens ⟨2025, 3, 10⟩ ⟨2025, 3, 11⟩ = .ja := by decide

/-- § 5 Abs 5: Ablehnung der Anzeige folgt, wenn die Anzeige nicht den gesetzlichen Voraussetzungen entspricht oder ein schwer
wiegender innerkirchlicher Mangel vorliegt (Eingabe `mangel`; ein leichter innerkirchlicher Mangel genügt nicht), nach fruchtlosem
Ablauf der Nachfrist oder bei offenbarer Aussichtslosigkeit der Aufforderung. Das Ergebnis ist eine Pflicht zur Ablehnung. -/
def ablehnungGeboten (mangel : Wertung.Wertung) (nachfristFruchtlos : Bool) (aussichtslos : Wertung.Wertung) : Wertung.Wertung :=
  if nachfristFruchtlos then mangel else Wertung.Wertung.und mangel aussichtslos

/-- § 6 Abs 1: Kirchengemeinden, die im Zeitpunkt des Inkrafttretens bestehen (wie § 3 Abs 1 des Evangelischen Gesetzes). -/
def gemeindeBestehend (inkraft gegruendet : Datum) (bestehtAmInkrafttreten : Bool) : Wertung.Wertung :=
  AustrianLawLean.EvKircheG.Rechtspersoenlichkeit.paragraph3Bestand inkraft gegruendet bestehtAmInkrafttreten

/-- § 6 Abs 2: Künftige Kirchengemeinden erlangen Rechtspersönlichkeit mit dem Tag des Einlangens der Anzeige. Nicht ausgefertigte oder
abgelehnte Anzeigen (§ 5 Abs 5) wirken nicht; fehlt die Satzung oder ihre Genehmigung, ist es `offen` (Lesart, siehe Kopf). Vor dem
26. April 2003 `offen`. -/
def gemeindeNeu (einlangen : Option Datum) (heute : Datum) (ausgefertigt satzungAngeschlossen : Bool) (genehmigung : Wertung.Wertung)
    (abgelehnt : Bool) : Wertung.Wertung :=
  if Datum.lt heute ⟨2003, 4, 26⟩ then .offen
  else if abgelehnt then .nein
  else match AustrianLawLean.EvKircheG.Rechtspersoenlichkeit.wirksamMitEinlangen einlangen heute ausgefertigt true with
    | .ja => if satzungAngeschlossen && genehmigung == .ja then .ja else .offen
    | w => w

/-- Fehlt ein Pflichtinhalt, ist die Verfassung nie `ja`. -/
theorem oo_verfassung_luecke (v : Verfassung) (g : Wertung.Wertung) (h : v.vollstaendig = false) :
    verfassungWirksam v g ≠ .ja := by
  cases g <;> simp [verfassungWirksam, h]

/-- Fehlt ein Pflichtinhalt, ist die Satzung nie `ja`. -/
theorem oo_satzung_luecke (s : Satzung) (g : Wertung.Wertung) (h : s.vollstaendig = false) :
    satzungWirksam s g ≠ .ja := by
  cases g <;> simp [satzungWirksam, h]

/-- Eine abgelehnte Anzeige begründet keine Rechtspersönlichkeit. -/
theorem oo_abgelehnt_keine_gemeinde (e : Option Datum) (heute : Datum) (a s : Bool) (g : Wertung.Wertung)
    (h : Datum.lt heute ⟨2003, 4, 26⟩ = false) : gemeindeNeu e heute a s g true = .nein := by
  simp [gemeindeNeu, h]

/-- Eine Gegenstimme verhindert die Einstimmigkeit. -/
theorem oo_einstimmig_gegenstimme (m z g : Nat) (hg : 0 < g) (hz : z + g ≤ m) :
    kommissionEinstimmig m z g = some .nein := by
  have h1 : ¬ (z + g > m) := by omega
  simp [kommissionEinstimmig, h1, hg]

/-- Stimmen alle zu, ist der Beschluss einstimmig. -/
theorem oo_einstimmig_alle (m : Nat) (hm : 0 < m) :
    kommissionEinstimmig m m 0 = some .ja := by
  simp [kommissionEinstimmig, hm]

/-- Ohne fruchtlose Nachfrist und ohne Aussichtslosigkeit ist die Ablehnung nicht geboten. -/
theorem oo_ablehnung_nicht_ohne_frist_oder_aussichtslosigkeit (m : Wertung.Wertung) : ablehnungGeboten m false .nein = .nein := by
  cases m <;> rfl

/-- Beispiel: Sechs Mitglieder (je zwei Vertreter der drei Kirchen, § 1 und § 2 Abs 1), alle stimmen zu: einstimmig (§ 2 Abs 3). -/
example : kommissionEinstimmig 6 6 0 = some .ja := by decide

/-- Beispiel: Eine Gegenstimme bei vier Mitgliedern: nicht einstimmig. -/
example : kommissionEinstimmig 4 3 1 = some .nein := by decide

/-- Beispiel: Mehr Stimmen als Mitglieder sind unmöglich. -/
example : kommissionEinstimmig 2 2 1 = none := by decide

/-- Beispiel: Eine Verfassung mit allen sechs Inhalten und Genehmigung ist wirksam. -/
example : verfassungWirksam ⟨true, true, true, true, true, true⟩ .ja = .ja := by decide

/-- Beispiel: Fehlt die Änderungsvorschrift (Z 6): ohne Genehmigung `nein`, trotz Genehmigung `offen`. -/
example : verfassungWirksam ⟨true, true, true, true, true, false⟩ .nein = .nein := by decide

example : verfassungWirksam ⟨true, true, true, true, true, false⟩ .ja = .offen := by decide

/-- Beispiel: Das Inkrafttreten am 26. April 2003 unterstellt, eine Anzeige am 26. Mai 2003 ist noch innerhalb der Monatsfrist. -/
example : anzeigeRechtzeitig ⟨2003, 4, 26⟩ ⟨2003, 5, 26⟩ = .ja := by decide

/-- Beispiel: Ein Einlangen nach dem gleichen Tag im nächsten Monat ist offen. -/
example : anzeigeRechtzeitig ⟨2003, 4, 26⟩ ⟨2003, 5, 27⟩ = .offen := by decide

/-- Beispiel: Eine Verurteilung zu 13 Monaten wegen Vorsatz, nicht getilgt, sperrt (§ 5 Abs 2). -/
example : keineSperreAbs2 [⟨true, true, 13, 0, .nein⟩] = .nein := by decide

/-- Beispiel: Genau zwölf Monate sind nicht mehr als ein Jahr: keine Sperre. -/
example : keineSperreAbs2 [⟨true, true, 12, 0, .nein⟩] = .ja := by decide

/-- Beispiel: Eine Verurteilung zu 13 Monaten, aber fahrlässig, sperrt nicht. -/
example : keineSperreAbs2 [⟨false, true, 13, 0, .nein⟩] = .ja := by decide

/-- Beispiel: Ist die Verurteilung getilgt oder unklar, ist es offen. -/
example : keineSperreAbs2 [⟨true, true, 13, 0, .offen⟩] = .offen := by decide

example : keineSperreAbs2 [⟨true, true, 13, 0, .ja⟩] = .offen := by decide

/-- Beispiel: Das Einlangen am 10. März 2025 wirkt frühestens ab dem 11. März 2025, nicht am 10. März selbst (§ 5 Abs 4). -/
example : bestellungFruehestens ⟨2025, 3, 10⟩ ⟨2025, 3, 10⟩ = .nein := by decide

example : bestellungFruehestens ⟨2025, 3, 10⟩ ⟨2025, 3, 11⟩ = .ja := by decide

/-- Beispiel: Genau zwölf Monate und ein Tag sind mehr als ein Jahr. -/
example : keineSperreAbs2 [⟨true, true, 12, 1, .nein⟩] = .nein := by decide

/-- Beispiel: Eine Kirchengemeinde, deren ausgefertigte Anzeige mit genehmigter Satzung am 1. Juni 2024 einlangt. -/
example : gemeindeNeu (some ⟨2024, 6, 1⟩) ⟨2024, 6, 1⟩ true true .ja false = .ja := by decide

/-- Beispiel: Ohne Satzung `offen`, abgelehnt `nein`. -/
example : gemeindeNeu (some ⟨2024, 6, 1⟩) ⟨2024, 6, 2⟩ true false .ja false = .offen := by decide

example : gemeindeNeu (some ⟨2024, 6, 1⟩) ⟨2024, 6, 2⟩ true true .ja true = .nein := by decide

end AustrianLawLean.OrientOrthodoxG.Kirchenrecht
