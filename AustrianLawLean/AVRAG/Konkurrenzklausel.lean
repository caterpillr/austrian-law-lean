import AustrianLawLean.Grundlagen.WertungSchnittstelle
import AustrianLawLean.ASVG.Beitragsgrundlage

/-!
# Konkurrenzklausel (§ 2c AVRAG; §§ 36, 37 AngG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026, CC BY 4.0. AVRAG § 2c (`NOR40177160`, seit
29. Dezember 2015), AVRAG § 2e (`NOR40177163`), AngG § 36 (`NOR40177169`), AngG § 37
(`NOR40177170`), ASVG § 45 (`NOR12113450`). Eine künftige Fassung nach dem 5. Dezember 2026 ist im
RIS (Abfrage mit `--datum 2027-06-01`) nicht kundgemacht.

Zitate:
* **§ 2c Abs 1 AVRAG:** „Eine Vereinbarung, durch die der/die Arbeitnehmer/in, auf dessen/deren
  Arbeitsverhältnis das Angestelltengesetz (AngG), BGBl. Nr. 292/1921, nicht anzuwenden ist, für die
  Zeit nach der Beendigung des Arbeitsverhältnisses in der Erwerbstätigkeit beschränkt wird
  (Konkurrenzklausel), ist nur insoweit wirksam, als: 1. der/die Arbeitnehmer/in im Zeitpunkt des
  Abschlusses der Vereinbarung nicht minderjährig ist; 2. sich die Beschränkung auf die Tätigkeit des
  Arbeitnehmers oder der Arbeitnehmerin in dem Geschäftszweig des Arbeitgebers oder der Arbeitgeberin
  bezieht und den Zeitraum eines Jahres nicht übersteigt; und 3. die Beschränkung nicht nach
  Gegenstand, Zeit oder Ort und im Verhältnis zu dem geschäftlichen Interesse, das der/die
  Arbeitgeber/in an ihrer Einhaltung hat, eine unbillige Erschwerung des Fortkommens des
  Arbeitnehmers oder der Arbeitnehmerin enthält.“
* **§ 2c Abs 2 AVRAG:** „Eine Vereinbarung nach Abs. 1 ist unwirksam, wenn sie im Rahmen eines
  Arbeitsverhältnisses getroffen wird, bei dem das für den letzten Monat des Arbeitsverhältnisses
  gebührende Entgelt das Zwanzigfache der Höchstbeitragsgrundlage nach § 45 des Allgemeinen
  Sozialversicherungsgesetzes (ASVG), BGBl. Nr. 189/1955, nicht übersteigt. Allfällige
  Sonderzahlungen sind bei der Ermittlung des Entgelts im Sinne des ersten Satzes außer Acht zu
  lassen.“
* **§ 2c Abs 3 AVRAG:** „Hat der/die Arbeitgeber/in durch schuldbares Verhalten dem/der
  Arbeitnehmer/in begründeten Anlass zum vorzeitigen Austritt oder zur Kündigung des
  Arbeitsverhältnisses gegeben, so kann er/sie die durch die Konkurrenzklausel begründeten Rechte
  gegen den/die Arbeitnehmer/in nicht geltend machen.“
* **§ 2c Abs 4 AVRAG:** „Das gleiche gilt, wenn der/die Arbeitgeber/in das Arbeitsverhältnis löst,
  es sei denn, dass der/die Arbeitnehmer/in durch schuldbares Verhalten hiezu begründeten Anlass
  gegeben oder dass der/die Arbeitgeber/in bei der Auflösung des Arbeitsverhältnisses erklärt hat,
  während der Dauer der Beschränkung dem/der Arbeitnehmer/in das ihm/ihr zuletzt zukommende Entgelt
  zu leisten.“
* **§ 2c Abs 5 AVRAG:** „Eine für den Fall des Zuwiderhandelns gegen die Konkurrenzklausel
  vereinbarte Konventionalstrafe ist nur insoweit wirksam, als diese das Sechsfache des für den
  letzten Monat des Arbeitsverhältnisses gebührenden Nettomonatsentgelts nicht übersteigt. Allfällige
  Sonderzahlungen sind bei der Berechnung des Nettoentgelts im Sinne des ersten Satzes außer Acht zu
  lassen. Hat der/die Arbeitnehmer/in für den Fall des Zuwiderhandelns gegen die Konkurrenzklausel
  eine Konventionalstrafe versprochen, so kann der/die Arbeitgeber/in nur die verwirkte
  Konventionalstrafe verlangen. Der Anspruch auf Erfüllung oder auf Ersatz eines weiteren Schadens
  ist ausgeschlossen.“
* **§ 2e AVRAG:** „Konventionalstrafen unterliegen dem richterlichen Mäßigungsrecht.“
* **§ 36 Abs 1 Z 2 AngG:** „sich die Beschränkung auf die Tätigkeit des Angestellten in dem
  Geschäftszweig des Dienstgebers bezieht und den Zeitraum eines Jahres nicht übersteigt“ (Abs 1 Z 1
  und 3 und Abs 2 lauten wie § 2c Abs 1 Z 1 und 3 und Abs 2 AVRAG, mit „Angestellter“ und
  „Dienstverhältnis“ statt „Arbeitnehmer“ und „Arbeitsverhältnis“).
* **§ 37 Abs 1 AngG:** „Hat der Dienstgeber durch schuldbares Verhalten dem Angestellten
  begründeten Anlaß zum vorzeitigen Austritt oder zur Kündigung des Dienstverhältnisses gegeben, so
  kann er die durch die Konkurrenzklausel begründeten Rechte gegen den Angestellten nicht geltend
  machen.“ Abs 2 und 3 entsprechen § 2c Abs 4 und 5 AVRAG.
* **§ 45 Abs 1 Satz 1 und 2 ASVG:** „Die allgemeine Beitragsgrundlage, die im Durchschnitt des
  Beitragszeitraumes oder des Teiles des Beitragszeitraumes, in dem Beitragspflicht bestanden hat,
  auf den Kalendertag entfällt, darf die Höchstbeitragsgrundlage nicht überschreiten. Als
  Höchstbeitragsgrundlage gilt der gemäß § 108 Abs. 1 und 3 festgestellte Betrag.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Verhältnis AngG und AVRAG

§ 2c AVRAG erfasst Arbeitnehmer, „auf dessen/deren Arbeitsverhältnis das Angestelltengesetz […]
nicht anzuwenden ist“ (Arbeiter), §§ 36, 37 AngG die Angestellten. Die beiden Regelungen haben
denselben Inhalt; das Modell hat darum **eine** Prüfung (`pruefe`) für beide und weist die
Gleichheit mit `pruefe_gleich_fuer_beide_grundlagen` nach. Die Grundlage ist nur eine Angabe
(`Grundlage`), keine zweite Regel.

## Rechtsprechung

OGH, Abfrage `ris.py judikatur "AngG §36" --gericht Justiz` (91 Treffer, die ersten zehn gesehen) und
`ris.py judikatur "AngG §36 Abs2"` (16 Treffer). Zu § 2c AVRAG selbst fand das RIS nur zwei
Rechtssätze des OLG Wien (RW0000407, RW0000409), nicht gelesen; die Rechtssätze zu § 36 AngG gelten
wegen des gleichen Wortlauts als **Analogie** auch für § 2c.
* **RS0029953** (OGH, 4Ob138/82 u. a.), wörtlich: »Die Konkurrenzklausel ist hinsichtlich des den
  Zeitraum von einem Jahr übersteigenden Zeitraumes teilnichtig; daher muss die für die Dauer einer
  Beschränkung von zwei Jahren vereinbarte Konventionalstrafe mit der Dauer des gesetzlich zulässigen
  Höchstausmaßes von einem Jahr in Einklang gebracht werden.« Daher kennt das Modell bei einer
  Dauer über einem Jahr das Ergebnis `nurBisZumHoechstmass` und nicht „unwirksam“.
* **RS0111387** (OGH, 9ObA209/98w u. a.): »[…] bei Fehlen einer bezahlten Karenz als Gegenleistung
  grundsätzlich ein unentgeltliches Rechtsgeschäft vorliegt, so dass dann die für den Arbeitnehmer
  günstigere Interpretation […] zu wählen ist« (Auslegung, nicht modelliert).
* **RS0118907** (OGH, 8ObA21/04b u. a.): »Mandantenschutzklauseln, welche einem Arbeitnehmer nach
  dessen Ausscheiden die Betreuung von Mandanten seines früheren Arbeitgebers […] verbieten, sind als
  dem § 36 AngG unterliegende Konkurrenzklauseln zu qualifizieren.«
* **RS0044166** (OGH, 8ObA225/95 u. a.): »Eine Geheimhaltungsvereinbarung über echte
  Geschäftsgeheimnisse und Betriebsgeheimnisse ist keine Konkurrenzklausel im Sinne des § 36 AngG
  und unterliegt nicht deren insbesondere zeitlichen Beschränkungen.«
Ob eine Klausel überhaupt eine Konkurrenzklausel ist, entscheidet der Inhalt, nicht die Bezeichnung
(RS0143734, 9ObA6/26m); das Modell nimmt das als gegeben (`istKonkurrenzklausel` im Fall).

## Befunde

* **Eine Regel für Angestellte und Arbeiter (`pruefe_gleich_fuer_beide_grundlagen`):** Ob die
  Klausel nach § 36 AngG oder nach § 2c AVRAG zu prüfen ist, ändert das Ergebnis nicht.
* **Entgeltgrenze 2026 (`entgeltgrenze2026`):** Das Zwanzigfache der Höchstbeitragsgrundlage ist
  20 mal 231 Euro, also 4 620 Euro. Das ASVG nennt die Höchstbeitragsgrundlage „auf den Kalendertag“
  (§ 45 Abs 1); das Modell nimmt diese Tagesgrenze mal 20 (Wortlaut von § 45 Abs 1; **bestätigt durch die Materialien**:
  ErläutRV 903 BlgNR XXV. GP, Vorblatt, `https://www.parlament.gv.at/dokument/XXV/I/903/fname_488275.pdf`:
  „Diese sollen nur für Arbeitnehmer/innen, deren letztes Monatsentgelt über dem 20-fachen der täglichen
  ASVG-Höchstbeitragsgrundlage liegt erlaubt sein (bisher betrug die Entgeltgrenze das 17-fache der
  täglichen ASVG-Höchstbeitragsgrundlage).“ Zu Z 4 (§ 2c AVRAG) ebenda: „[…] wird der Multiplikator für die
  Berechnung der Entgeltgrenze auf das 20-fache der ASVG-Höchstbeitragsgrundlage angehoben; die
  Entgeltgrenze beträgt damit für das Jahr 2016 € 3.240.“ Das sind 20 mal 162 Euro; die 162 Euro nennt die
  Kundmachung BGBl. II Nr. 417/2015, Art 1 § 1 Z 2: „die tägliche Höchstbeitragsgrundlage auf Grund des § 108
  Abs. 3 ASVG mit 162,00 €“. Zu §§ 36 Abs 2 und 37 Abs 3 AngG verweisen die Erläuterungen
  auf § 2c AVRAG. Eine Rechtsprechungsstelle zur Höhe wurde nicht gefunden; die monatliche
  Höchstbeitragsgrundlage kennt § 45 Abs 3 nur für freie Dienstnehmer). Die Kundmachung BGBl. II
  Nr. 263/2025 nennt in Art 1 § 1 Z 2 die tägliche Höchstbeitragsgrundlage mit 231,00 €. Wer im letzten Monat 4 620 Euro oder weniger verdient,
  ist nie gebunden (`entgelt_an_der_grenze_unwirksam`); schon ein Cent mehr genügt für diese Hürde
  (`ein_cent_ueber_der_grenze`).
* **Wirksam heißt alle Hürden (`wirksam_nur_wenn_alle_huerden`):** Das Ergebnis `wirksam` kommt nur
  vor, wenn der Arbeitnehmer volljährig war, die Dauer höchstens ein Jahr beträgt, die Beschränkung
  im Geschäftszweig bleibt, keine unbillige Erschwerung vorliegt und das Entgelt über der Grenze
  liegt. Mehr Entgelt macht eine wirksame Klausel nie unwirksam (`mehr_entgelt_bleibt_wirksam`).
* **Kündigt der Arbeitgeber, ist die Klausel tot (`ag_kuendigung_ohne_erklaerung`):** Es sei denn,
  der Arbeitnehmer gab schuldhaft Anlass oder der Arbeitgeber erklärt, während der Beschränkung das
  zuletzt zukommende Entgelt zu zahlen (`ag_kuendigung_mit_entgeltzusage`).
* **Konventionalstrafe höchstens sechs Nettomonatsentgelte (`strafe_hoechstens_sechsfach`):** Der
  wirksame Betrag ist nie höher als das Sechsfache und nie höher als die vereinbarte Strafe; liegt die
  Strafe darunter, bleibt sie ganz (`strafe_unter_grenze_bleibt`).

**Annahmen:** (1) Beträge in Cent. (2) Die Höchstbeitragsgrundlage je Kalendertag ist ein Parameter
(`hbgTag`); für 2026 steht sie in `ASVG.Beitragsgrundlage.hbgTag2026`. Welche Höchstbeitragsgrundlage
für den „letzten Monat“ gilt (Jahr der Beendigung), ist Sache des Aufrufers. (3) Die Dauer wird in
ganzen Monaten gerechnet; „ein Jahr“ sind 12 Monate. (4) Ob die Beschränkung im Geschäftszweig bleibt
und ob sie das Fortkommen unbillig erschwert (Abs 1 Z 2 und 3), sind unbestimmte Begriffe und daher
Parameter, nicht entschieden. Die unbillige Erschwerung ist eine Wertung (`Wertung`, AP 209c: ja, nein, offen, Voreinstellung
`offen`); der Geschäftszweig bleibt vorerst ein Wahrheitswert (offener Befund zur Kernlogik, siehe Bericht zu AP 209c). (5) Das Ergebnis `nurBisZumHoechstmass` sagt nur, dass die
Klausel über das Jahr hinaus teilnichtig ist (RS0029953); ob die anderen Hürden erfüllt sind, prüft
das Modell zuerst und gibt dann gegebenenfalls ihre Unwirksamkeit aus.

## Nicht modelliert

* Das richterliche Mäßigungsrecht für Konventionalstrafen (§ 2e AVRAG, § 1336 Abs 2 ABGB): Die
  Höchstgrenze nach Abs 5 ist eine Obergrenze, die das Gericht weiter senken kann.
* § 2c Abs 5 Satz 3 und 4: Hat der Arbeitnehmer eine Konventionalstrafe versprochen, kann der
  Arbeitgeber nur die verwirkte Strafe verlangen; ein Anspruch auf Erfüllung oder auf Ersatz eines
  weiteren Schadens ist ausgeschlossen. Das Modul prüft nur die Höchstgrenze der Strafe.
* Das Nettomonatsentgelt wird vom Aufrufer eingesetzt; die Berechnung (Lohnsteuer, Sozialversicherung)
  ist nicht Teil des Moduls. Die Sonderzahlungen bleiben nach Abs 2 und 5 jeweils außer Acht und
  sind daher kein Eingabewert.
* Auslegung (§§ 914 f ABGB, RS0111387), Abgrenzung zu Verschwiegenheit und Kundenschutz (RS0044166,
  RS0118907), Bezahlte Karenz als Gegenleistung, Feststellungsklage, Verjährung und Verfall.
* Freie Dienstnehmer (§ 1164a ABGB und das jeweilige Vertragsrecht) und Lehrlinge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 2c, § 2e AVRAG, §§ 36, 37 AngG, ASVG § 45, OGH RS0029953 | `pruefe_gleich_fuer_beide_grundlagen`, `wirksam_nur_wenn_alle_huerden`, `entgelt_an_der_grenze_unwirksam`, `mehr_entgelt_bleibt_wirksam`, `strafe_hoechstens_sechsfach`

namespace AustrianLawLean.AVRAG.Konkurrenzklausel

/-- Welches Gesetz die Klausel regelt: Angestellte §§ 36, 37 AngG, sonstige Arbeitnehmer § 2c
    AVRAG (Abs 1: Arbeitsverhältnis, „auf dessen/deren […] das Angestelltengesetz […] nicht
    anzuwenden ist“). -/
inductive Grundlage where
  /-- Angestellter: §§ 36, 37 AngG. -/
  | angG
  /-- Sonstiger Arbeitnehmer: § 2c AVRAG. -/
  | avrag
  deriving DecidableEq, Repr

/-- Die Klausel und das Arbeitsverhältnis, soweit § 2c Abs 1 und 2 AVRAG (bzw. § 36 AngG) darauf
    abstellt. -/
structure Klausel where
  /-- Grundlage (Angestellter oder nicht); ändert das Ergebnis nicht. -/
  grundlage : Grundlage
  /-- Abs 1 Z 1: Der Arbeitnehmer war beim Abschluss minderjährig. -/
  minderjaehrigBeiAbschluss : Bool
  /-- Abs 1 Z 2: Dauer der Beschränkung in ganzen Monaten. -/
  dauerMonate : Nat
  /-- Abs 1 Z 2: Die Beschränkung bezieht sich auf die Tätigkeit des Arbeitnehmers im Geschäftszweig
      des Arbeitgebers (unbestimmter Begriff, Parameter). -/
  imGeschaeftszweig : Bool
  /-- Abs 1 Z 3: Die Beschränkung enthält nach Gegenstand, Zeit oder Ort eine unbillige Erschwerung
      des Fortkommens (unbestimmter Rechtsbegriff: Wertung ja, nein oder offen). -/
  unbilligeErschwerung : Grundlagen.Wertung.Wertung
  /-- Abs 2: Entgelt des letzten Monats in Cent, ohne Sonderzahlungen. -/
  entgeltLetzterMonat : Nat
  deriving DecidableEq, Repr

/-- Wirksamkeit der Klausel nach Abs 1 und 2. -/
inductive Ergebnis where
  /-- Alle Hürden von Abs 1 und 2 sind genommen. -/
  | wirksam
  /-- Abs 1 Z 1: Minderjähriger beim Abschluss. -/
  | unwirksamMinderjaehrig
  /-- Abs 2: Entgelt höchstens das Zwanzigfache der Höchstbeitragsgrundlage. -/
  | unwirksamEntgeltgrenze
  /-- Abs 1 Z 2: Beschränkung nicht auf die Tätigkeit im Geschäftszweig des Arbeitgebers. -/
  | unwirksamGeschaeftszweig
  /-- Abs 1 Z 3: unbillige Erschwerung des Fortkommens. -/
  | unwirksamUnbilligeErschwerung
  /-- Abs 1 Z 2: Dauer über einem Jahr; nach RS0029953 teilnichtig, soweit sie ein Jahr übersteigt
      („nur insoweit wirksam“). -/
  | nurBisZumHoechstmass
  /-- Offen: Die harten Hürden (Minderjährigkeit, Entgeltgrenze, Geschäftszweig) sind genommen, aber ob die
      Beschränkung das Fortkommen unbillig erschwert (Abs 1 Z 3), ist nicht entschieden. Entschieden `ja` ergibt
      `unwirksamUnbilligeErschwerung`, `nein` die Dauerprüfung (`wirksam` oder `nurBisZumHoechstmass`): Beide
      Ausgänge sind verschieden. -/
  | offen
  deriving DecidableEq, Repr

/-- Die Entgeltgrenze des Abs 2 in Cent: das Zwanzigfache der Höchstbeitragsgrundlage je Kalendertag
    (§ 45 Abs 1 ASVG), `hbgTag` in Cent. Wirksam ist die Klausel erst bei einem Entgelt, das
    diesen Betrag **übersteigt**. -/
def entgeltgrenze (hbgTag : Nat) : Nat := 20 * hbgTag

/-- Die Entgeltgrenze 2026: 20 mal die tägliche Höchstbeitragsgrundlage 2026 aus
    `ASVG.Beitragsgrundlage` (231 Euro), also 4 620 Euro. -/
def entgeltgrenze2026 : Nat := entgeltgrenze ASVG.Beitragsgrundlage.hbgTag2026

/-- Prüfung nach § 2c Abs 1 und 2 AVRAG, gleichlautend § 36 Abs 1 und 2 AngG. Die Reihenfolge der
    Hürden ist nur für die Meldung des ersten Mangels wichtig: Minderjährigkeit, Entgeltgrenze,
    Geschäftszweig, unbillige Erschwerung; erst dann die Dauer. Die harten Hürden (Tatsachen) kommen vor der Wertung:
    Was feststeht, schlägt eine offene Unbilligkeit. Ist nur die Unbilligkeit offen, ist das Ergebnis `offen`.
    Gerechnet: § 36 Abs 1 Satz 1, § 36 Abs 2 Satz 1, § 36 Abs 2 Satz 2 AngG. -/
def pruefe (hbgTag : Nat) (k : Klausel) : Ergebnis :=
  if k.minderjaehrigBeiAbschluss then .unwirksamMinderjaehrig
  else if k.entgeltLetzterMonat ≤ entgeltgrenze hbgTag then .unwirksamEntgeltgrenze
  else if !k.imGeschaeftszweig then .unwirksamGeschaeftszweig
  else
    match k.unbilligeErschwerung with
    | .ja => .unwirksamUnbilligeErschwerung
    | .offen => .offen
    | .nein => if 12 < k.dauerMonate then .nurBisZumHoechstmass else .wirksam

/-- Die Gleichheit von § 36 AngG und § 2c AVRAG im Modell: Die Grundlage ändert das Ergebnis nicht. -/
theorem pruefe_gleich_fuer_beide_grundlagen (hbgTag : Nat) (k : Klausel) (g : Grundlage) :
    pruefe hbgTag { k with grundlage := g } = pruefe hbgTag k := by
  simp [pruefe]

/-- Hauptsatz: Das Ergebnis `wirksam` gibt es nur, wenn alle Hürden von Abs 1 und 2 genommen sind. -/
theorem wirksam_nur_wenn_alle_huerden (hbgTag : Nat) (k : Klausel)
    (h : pruefe hbgTag k = .wirksam) :
    k.minderjaehrigBeiAbschluss = false ∧ entgeltgrenze hbgTag < k.entgeltLetzterMonat ∧
    k.imGeschaeftszweig = true ∧ k.unbilligeErschwerung = .nein ∧ k.dauerMonate ≤ 12 := by
  rcases k with ⟨g, a, d, i, u, e⟩
  cases a <;> cases i <;> cases u <;> by_cases h1 : e ≤ entgeltgrenze hbgTag <;>
    by_cases h2 : 12 < d <;> simp [pruefe, h1, h2] at h ⊢ <;> omega

/-- Wer im letzten Monat höchstens das Zwanzigfache der Höchstbeitragsgrundlage verdient, ist nie
    durch eine Konkurrenzklausel gebunden (außer sie wäre schon wegen Minderjährigkeit unwirksam):
    das Ergebnis ist nicht `wirksam` und nicht `nurBisZumHoechstmass`. -/
theorem entgelt_an_der_grenze_unwirksam (hbgTag : Nat) (k : Klausel)
    (h : k.entgeltLetzterMonat ≤ entgeltgrenze hbgTag) :
    pruefe hbgTag k ≠ .wirksam ∧ pruefe hbgTag k ≠ .nurBisZumHoechstmass := by
  unfold pruefe
  by_cases h1 : k.minderjaehrigBeiAbschluss = true <;> simp [h1, h]

/-- Mehr Entgelt macht eine wirksame Klausel nie unwirksam: Ist die Klausel bei einem Entgelt
    wirksam, ist sie es auch bei einem höheren (sonst gleich). -/
theorem mehr_entgelt_bleibt_wirksam (hbgTag : Nat) (k : Klausel) (mehr : Nat)
    (h : pruefe hbgTag k = .wirksam) :
    pruefe hbgTag { k with entgeltLetzterMonat := k.entgeltLetzterMonat + mehr } = .wirksam := by
  obtain ⟨h1, h2, h3, h4, h5⟩ := wirksam_nur_wenn_alle_huerden hbgTag k h
  have : ¬ (k.entgeltLetzterMonat + mehr ≤ entgeltgrenze hbgTag) := by omega
  simp [pruefe, h1, h3, h4, this, show ¬ 12 < k.dauerMonate by omega]

/-- **Satz (Verhaltenserhalt, AP 209c):** Ist die Unbilligkeit entschieden (`ofBool b`), liefert `pruefe` genau die frühere
    Kette von Verzweigungen mit dem Wahrheitswert `b`. -/
theorem pruefe_wie_bisher (hbgTag : Nat) (k : Klausel) (b : Bool)
    (h : k.unbilligeErschwerung = Grundlagen.Wertung.Wertung.ofBool b) :
    pruefe hbgTag k =
      (if k.minderjaehrigBeiAbschluss then .unwirksamMinderjaehrig
       else if k.entgeltLetzterMonat ≤ entgeltgrenze hbgTag then .unwirksamEntgeltgrenze
       else if !k.imGeschaeftszweig then .unwirksamGeschaeftszweig
       else if b then .unwirksamUnbilligeErschwerung
       else if 12 < k.dauerMonate then .nurBisZumHoechstmass
       else .wirksam) := by
  cases b <;> simp [pruefe, h, Grundlagen.Wertung.Wertung.ofBool]

/-- Die Klausel als Eingabe: `k'` verfeinert `k`, wenn es sich nur in der Wertung `unbilligeErschwerung` unterscheidet und
    diese verfeinert; entschieden heißt: `unbilligeErschwerung` ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Klausel :=
  ⟨fun k k' => ∃ u, k' = { k with unbilligeErschwerung := u } ∧ Grundlagen.Wertung.Wertung.Verfeinert k.unbilligeErschwerung u,
   fun k => k.unbilligeErschwerung ≠ .offen⟩

/-- Das Ergebnis als flacher Ergebnistyp mit dem Offen-Ausgang `Ergebnis.offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ergebnis :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Ergebnis.offen

/-- **Satz (Monotonie, `pruefe`, Schnittstelle):** Entscheidet man die Unbilligkeit, verfeinert sich das Ergebnis: Ein
    offenes Ergebnis darf sich entscheiden, ein entschiedenes bleibt gleich (`Monoton.bestimmt_bleibt`). -/
theorem pruefe_monoton (hbgTag : Nat) : Grundlagen.WertungSchnittstelle.Monoton (pruefe hbgTag) := by
  rintro ⟨g, a, d, i, w, e⟩ _ ⟨u, rfl, hu⟩
  show pruefe hbgTag _ = .offen ∨ pruefe hbgTag _ = pruefe hbgTag _
  cases a <;> cases i <;> cases w <;> cases u <;> by_cases h1 : e ≤ entgeltgrenze hbgTag <;>
    by_cases h2 : 12 < d <;> simp_all [pruefe, Grundlagen.Wertung.Wertung.Verfeinert]

/-- **Satz (Exaktheit, `pruefe`, Schnittstelle):** Ist das Ergebnis `offen`, gibt es zwei Verfeinerungen der Unbilligkeit
    mit entschiedenen, verschiedenen Ergebnissen: `ja` ergibt `unwirksamUnbilligeErschwerung`, `nein` die Dauerprüfung
    (`wirksam` oder `nurBisZumHoechstmass`). Die Wertung kommt im Ausdruck genau einmal vor (read-once). -/
theorem pruefe_exakt (hbgTag : Nat) : Grundlagen.WertungSchnittstelle.Exakt (pruefe hbgTag) := by
  intro k ho
  have ho' : pruefe hbgTag k = .offen := Decidable.of_not_not ho
  have hk : k.minderjaehrigBeiAbschluss = false ∧ ¬ k.entgeltLetzterMonat ≤ entgeltgrenze hbgTag ∧
      k.imGeschaeftszweig = true ∧ k.unbilligeErschwerung = .offen := by
    rcases k with ⟨g, a, d, i, w, e⟩
    cases a <;> cases i <;> cases w <;> by_cases h1 : e ≤ entgeltgrenze hbgTag <;>
      by_cases h2 : 12 < d <;> simp_all [pruefe]
  obtain ⟨hm, he, hg, hw⟩ := hk
  have p1 : pruefe hbgTag { k with unbilligeErschwerung := .ja } = .unwirksamUnbilligeErschwerung := by
    simp [pruefe, hm, he, hg]
  have p2 : pruefe hbgTag { k with unbilligeErschwerung := .nein } ≠ .unwirksamUnbilligeErschwerung ∧
      pruefe hbgTag { k with unbilligeErschwerung := .nein } ≠ .offen := by
    by_cases h : 12 < k.dauerMonate <;> simp [pruefe, hm, he, hg, h]
  refine ⟨{ k with unbilligeErschwerung := .ja }, { k with unbilligeErschwerung := .nein },
    ⟨.ja, rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩, ⟨.nein, rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩, ?_, ?_, ?_⟩
  · show pruefe hbgTag { k with unbilligeErschwerung := .ja } ≠ .offen
    rw [p1]; simp
  · exact p2.2
  · show ¬ (pruefe hbgTag { k with unbilligeErschwerung := .ja } = .offen ∨
      pruefe hbgTag { k with unbilligeErschwerung := .ja } = pruefe hbgTag { k with unbilligeErschwerung := .nein })
    rw [p1]
    intro hcon
    rcases hcon with hcon | hcon
    · exact absurd hcon (by simp)
    · exact p2.1 hcon.symm

/-- **Satz (Monotonie und Exaktheit, `pruefe`, Schnittstelle):** `pruefe_monoton` und `pruefe_exakt`; damit ist das Ergebnis
    `offen` genau dann, wenn zwei Verfeinerungen der Unbilligkeit verschieden ausgehen
    (`Grundlagen.WertungSchnittstelle.offen_gdw`). -/
theorem pruefe_monoton_exakt (hbgTag : Nat) :
    Grundlagen.WertungSchnittstelle.Monoton (pruefe hbgTag) ∧ Grundlagen.WertungSchnittstelle.Exakt (pruefe hbgTag) :=
  ⟨pruefe_monoton hbgTag, pruefe_exakt hbgTag⟩

/-- **Satz (Vollständigkeit, `pruefe`, Schnittstelle):** Ist `unbilligeErschwerung` entschieden, ist das Ergebnis von
    `pruefe` nicht `offen` (`Grundlagen.WertungSchnittstelle.Exakt.vollstaendig`); das bindet zugleich `Entschieden`
    der Instanz für `Klausel`. -/
theorem pruefe_vollstaendig (hbgTag : Nat) : Grundlagen.WertungSchnittstelle.Vollstaendig (pruefe hbgTag) :=
  Grundlagen.WertungSchnittstelle.Exakt.vollstaendig
    (by
      rintro k _ he ⟨u, rfl, hu⟩
      have e := Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt hu he
      rw [← e])
    (pruefe_exakt hbgTag)

/-- Nicht-Leerheit von `Verfeinerbar.Entschieden` für `Klausel` (`pruefe_vollstaendig`). -/
example :
    let k : Klausel := { grundlage := .angG, minderjaehrigBeiAbschluss := false, dauerMonate := 12,
                         imGeschaeftszweig := true, unbilligeErschwerung := .nein, entgeltLetzterMonat := 500000 }
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden k ∧
    Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden (pruefe 23100 k) := by
  have h : Grundlagen.WertungSchnittstelle.Verfeinerbar.Entschieden
      ({ grundlage := .angG, minderjaehrigBeiAbschluss := false, dauerMonate := 12,
         imGeschaeftszweig := true, unbilligeErschwerung := .nein, entgeltLetzterMonat := 500000 } : Klausel) := by
    intro h; cases h
  exact ⟨h, pruefe_vollstaendig 23100 _ h⟩

/-- **Satz (feststehend schlägt offen):** Steht ein harter Mangel fest (Minderjährigkeit, Entgeltgrenze oder Geschäftszweig),
    ist das Ergebnis nicht `offen`, auch wenn die Unbilligkeit offen ist. -/
theorem harter_mangel_schlaegt_offen (hbgTag : Nat) (k : Klausel)
    (h : k.minderjaehrigBeiAbschluss = true ∨ k.entgeltLetzterMonat ≤ entgeltgrenze hbgTag ∨
      k.imGeschaeftszweig = false) :
    pruefe hbgTag k ≠ .offen := by
  by_cases h1 : k.minderjaehrigBeiAbschluss = true
  · simp [pruefe, h1]
  by_cases h2 : k.entgeltLetzterMonat ≤ entgeltgrenze hbgTag
  · simp [pruefe, h1, h2]
  have h3 : k.imGeschaeftszweig = false := by
    rcases h with h | h | h
    · exact absurd h h1
    · exact absurd h h2
    · exact h
  simp [pruefe, h1, h2, h3]

/-! ## Geltendmachung (§ 2c Abs 3 und 4, § 37 Abs 1 und 2 AngG) -/

/-- Wie das Arbeitsverhältnis endete, soweit Abs 3 und 4 darauf abstellen. -/
structure Beendigung where
  /-- Abs 3: Der Arbeitgeber gab durch schuldbares Verhalten begründeten Anlass zum vorzeitigen
      Austritt oder zur Kündigung durch den Arbeitnehmer. -/
  agGabAnlass : Bool
  /-- Abs 4: Der Arbeitgeber hat das Arbeitsverhältnis gelöst (Kündigung oder Entlassung). -/
  agLoeste : Bool
  /-- Abs 4: Der Arbeitnehmer gab durch schuldbares Verhalten begründeten Anlass zur Lösung. -/
  anGabAnlass : Bool
  /-- Abs 4: Der Arbeitgeber hat bei der Auflösung erklärt, während der Dauer der Beschränkung das
      zuletzt zukommende Entgelt zu leisten. -/
  agErklaertEntgelt : Bool
  deriving DecidableEq, Repr

/-- Kann der Arbeitgeber die Rechte aus der (wirksamen) Klausel geltend machen? Nein bei Abs 3; nein
    bei Abs 4, wenn der Arbeitgeber löst, es sei denn, der Arbeitnehmer gab schuldhaft Anlass oder
    der Arbeitgeber erklärt die Entgeltzahlung. -/
def kannGeltendMachen (b : Beendigung) : Bool :=
  !b.agGabAnlass && (!b.agLoeste || b.anGabAnlass || b.agErklaertEntgelt)

/-- Kündigt der Arbeitgeber ohne Verschulden des Arbeitnehmers und ohne Erklärung, kann er die
    Klausel nie geltend machen (§ 2c Abs 4, § 37 Abs 2 AngG). -/
theorem ag_kuendigung_ohne_erklaerung (b : Beendigung) (h1 : b.agLoeste = true)
    (h2 : b.anGabAnlass = false) (h3 : b.agErklaertEntgelt = false) :
    kannGeltendMachen b = false := by
  simp [kannGeltendMachen, h1, h2, h3]

/-- Mit der Erklärung, während der Beschränkung das zuletzt zukommende Entgelt zu zahlen, bleibt die
    Klausel geltend zu machen, außer der Arbeitgeber gab selbst schuldhaft Anlass (Abs 3). -/
theorem ag_kuendigung_mit_entgeltzusage (b : Beendigung) (h1 : b.agGabAnlass = false)
    (h2 : b.agErklaertEntgelt = true) : kannGeltendMachen b = true := by
  simp [kannGeltendMachen, h1, h2]

/-! ## Konventionalstrafe (§ 2c Abs 5, § 37 Abs 3 AngG) -/

/-- Der wirksame Teil einer vereinbarten Konventionalstrafe (Cent): höchstens das Sechsfache des
    Nettomonatsentgelts des letzten Monats (ohne Sonderzahlungen), `nettoMonat` in Cent. § 37 Abs 3 Satz 3 und 4 AngG (nur die
    verwirkte Strafe, weder Erfüllung noch weiterer Schaden) rechnet `AngG.Austritt26.verlangbar37`.
    Gerechnet: § 37 Abs 3 Satz 1, § 37 Abs 3 Satz 2 AngG. -/
def wirksameStrafe (nettoMonat vereinbart : Nat) : Nat := min vereinbart (6 * nettoMonat)

/-- Die wirksame Strafe ist nie höher als das Sechsfache des Nettomonatsentgelts und nie höher als
    die vereinbarte Strafe. -/
theorem strafe_hoechstens_sechsfach (nettoMonat vereinbart : Nat) :
    wirksameStrafe nettoMonat vereinbart ≤ 6 * nettoMonat ∧
    wirksameStrafe nettoMonat vereinbart ≤ vereinbart := by
  unfold wirksameStrafe; omega

/-- Liegt die vereinbarte Strafe nicht über dem Sechsfachen, bleibt sie ganz wirksam. -/
theorem strafe_unter_grenze_bleibt (nettoMonat vereinbart : Nat) (h : vereinbart ≤ 6 * nettoMonat) :
    wirksameStrafe nettoMonat vereinbart = vereinbart := by
  unfold wirksameStrafe; omega

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Eine Klausel, die alle Hürden nimmt: volljährig, 6 Monate, Geschäftszweig, keine unbillige
    Erschwerung, 5 000 Euro Entgelt. -/
def beispielKlausel : Klausel :=
  { grundlage := .angG, minderjaehrigBeiAbschluss := false, dauerMonate := 6,
    imGeschaeftszweig := true, unbilligeErschwerung := .nein, entgeltLetzterMonat := 500000 }

/-- Alle fünf Ergebnisse und beide Grundlagen kommen vor (2026, 231 Euro je Kalendertag). -/
example : pruefe ASVG.Beitragsgrundlage.hbgTag2026 beispielKlausel = .wirksam := by decide

example : pruefe ASVG.Beitragsgrundlage.hbgTag2026
    { beispielKlausel with minderjaehrigBeiAbschluss := true } = .unwirksamMinderjaehrig := by decide

example : pruefe ASVG.Beitragsgrundlage.hbgTag2026
    { beispielKlausel with grundlage := .avrag, entgeltLetzterMonat := 450000 }
    = .unwirksamEntgeltgrenze := by decide

example : pruefe ASVG.Beitragsgrundlage.hbgTag2026
    { beispielKlausel with imGeschaeftszweig := false } = .unwirksamGeschaeftszweig := by decide

example : pruefe ASVG.Beitragsgrundlage.hbgTag2026
    { beispielKlausel with unbilligeErschwerung := .ja } = .unwirksamUnbilligeErschwerung := by
  decide

/-- **Beispiel (offene Unbilligkeit, AP 209c):** Ist nur die Unbilligkeit offen, ist das Ergebnis `offen`; ein feststehender
    harter Mangel schlägt die offene Wertung (Minderjährigkeit, Entgeltgrenze, Geschäftszweig). Die Dauer über einem Jahr
    ändert am offenen Ergebnis nichts (beide Ausgänge der Wertung bleiben verschieden). -/
theorem unbilligkeit_offen_beispiele :
    pruefe ASVG.Beitragsgrundlage.hbgTag2026 { beispielKlausel with unbilligeErschwerung := .offen } = .offen ∧
    pruefe ASVG.Beitragsgrundlage.hbgTag2026
      { beispielKlausel with unbilligeErschwerung := .offen, dauerMonate := 24 } = .offen ∧
    pruefe ASVG.Beitragsgrundlage.hbgTag2026
      { beispielKlausel with unbilligeErschwerung := .offen, minderjaehrigBeiAbschluss := true } =
      .unwirksamMinderjaehrig ∧
    pruefe ASVG.Beitragsgrundlage.hbgTag2026
      { beispielKlausel with unbilligeErschwerung := .offen, entgeltLetzterMonat := 450000 } =
      .unwirksamEntgeltgrenze ∧
    pruefe ASVG.Beitragsgrundlage.hbgTag2026
      { beispielKlausel with unbilligeErschwerung := .offen, imGeschaeftszweig := false } =
      .unwirksamGeschaeftszweig := by
  decide

example : pruefe ASVG.Beitragsgrundlage.hbgTag2026
    { beispielKlausel with dauerMonate := 24 } = .nurBisZumHoechstmass := by decide

/-- Die Grenze 2026 sind 4 620 Euro. -/
theorem entgeltgrenze2026_wert : entgeltgrenze2026 = 462000 := by decide

/-- An der Grenze (4 620 Euro) unwirksam. -/
theorem entgelt_an_der_grenze_2026 :
    pruefe ASVG.Beitragsgrundlage.hbgTag2026 { beispielKlausel with entgeltLetzterMonat := 462000 }
      = .unwirksamEntgeltgrenze := by decide

/-- Ein Cent mehr genügt für diese Hürde. -/
theorem ein_cent_ueber_der_grenze :
    pruefe ASVG.Beitragsgrundlage.hbgTag2026 { beispielKlausel with entgeltLetzterMonat := 462001 }
      = .wirksam := by decide

/-- Ein Beispiel, das die Annahmen von `ag_kuendigung_ohne_erklaerung` erfüllt. -/
example : kannGeltendMachen
    { agGabAnlass := false, agLoeste := true, anGabAnlass := false, agErklaertEntgelt := false }
    = false := by decide

/-- Alle Ausgänge von `kannGeltendMachen`: Austritt des Arbeitnehmers (ja), Entgeltzusage (ja),
    Anlass des Arbeitgebers (nein), Kündigung ohne Zusage (nein). -/
example : kannGeltendMachen
    { agGabAnlass := false, agLoeste := false, anGabAnlass := false, agErklaertEntgelt := false }
    = true := by decide

example : kannGeltendMachen
    { agGabAnlass := false, agLoeste := true, anGabAnlass := false, agErklaertEntgelt := true }
    = true := by decide

example : kannGeltendMachen
    { agGabAnlass := true, agLoeste := false, anGabAnlass := false, agErklaertEntgelt := false }
    = false := by decide

/-- Beispiel zur Konventionalstrafe: bei 3 000 Euro netto höchstens 18 000 Euro; 24 000 Euro
    vereinbart, 18 000 Euro wirksam; 10 000 Euro vereinbart, 10 000 Euro wirksam. -/
example : wirksameStrafe 300000 2400000 = 1800000 := by decide
example : wirksameStrafe 300000 1000000 = 1000000 := by decide

end AustrianLawLean.AVRAG.Konkurrenzklausel
