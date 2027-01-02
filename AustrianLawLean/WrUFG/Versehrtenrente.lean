import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum

/-!
# Unfallfürsorgegesetz 1967 Wien: Versehrtenrente, Zusatzrente und Versehrtengeld (§§ 7, 8, 10, 16)

Fassung: RIS, Landesrecht Wien, Unfallfürsorgegesetz 1967 (Gesetzesnummer `20000103`), in Kraft am 2. Jänner 2027
(Abfrage aus der Nacht vom 1. auf den 2. Jänner 2027, CC BY 4.0). Die Dokumentnummern der Bestimmungen, wie sie
heute gelten:
Dokumentnummern je Bestimmung: § 7 `LWI40012600`, § 8 `LWI40002201`, § 10 `LWI40002203`, § 16 `LWI40002209`, § 25 `LWI40015910`.
Geltung: § 7 in der Fassung ab 1. Jänner 2018 (Vorfassung bis 31. Dezember 2017 nicht gelesen, nicht
modelliert); § 25 in der Fassung ab 1. Jänner 2023 (nur die Eingabe „Bemessungsgrundlage“ wird hier benannt).
§ 12 (Kinderzulage) und § 17 (Witwenrente) gelten in der Fassung ab 6. Dezember 2024 und sind hier nicht modelliert.

Zitate:
* **§ 7 Abs 1:** „Dem Versehrten gebührt die Grundrente, wenn seine Erwerbsfähigkeit durch die Folgen eines Dienstunfalles
  oder einer Berufskrankheit über drei Monate nach dem Zeitpunkt des Eintrittes der Versehrtheit hinaus um mindestens 20 v.H.
  vermindert ist.“
* **§ 7 Abs 2 (Einleitung):** „Dem Versehrten gebührt die Grundrente auch, wenn seine Erwerbsfähigkeit durch die Folgen eines
  Dienstunfalles oder einer Berufskrankheit über drei Monate nach dem Zeitpunkt des Eintrittes der Versehrheit hinaus um
  mindestens 10 v.H. vermindert ist, sofern die gesamte Minderung der Erwerbsfähigkeit nach Berücksichtigung der Folgen
  nachstehender, dem Dienstunfall oder der Berufskrankheit vorangegangener Schädigungen 20 v.H. erreicht:“
* **§ 7 Abs 4:** „Abweichend von den Abs. 1 und 2 gebührt dem Versehrten wegen einer Berufskrankheit gemäß § 2 Z. 11 lit. b
  die Versehrtenrente nur dann, wenn seine Erwerbsfähigkeit durch die Folgen dieser Berufskrankheit über drei Monate nach dem
  Zeitpunkt des Eintrittes der Versehrtheit hinaus um mindestens 50 v.H. vermindert ist.“
* **§ 7 Abs 6 Satz 1:** „Das Vorliegen eines Dienstunfalles oder einer Berufskrankheit ist auf Antrag oder von Amts wegen
  festzustellen.“
* **§ 8 Abs 2:** „Als Grundrente gebühren, wenn der Versehrte infolge des Dienstunfalles oder der Berufskrankheit 1. völlig
  erwerbsunfähig ist, 66 2/3 v.H. der Bemessungsgrundlage (Vollrente); 2. teilweise erwerbsunfähig ist, der dem Grad seiner
  Erwerbsfähigkeitsminderung entsprechende Hundertsatz der Vollrente (Teilrente).“
* **§ 8 Abs 3:** „Der Grad der Minderung der Erwerbsfähigkeit ist nach durch zehn teilbaren Hundertsätzen zu bestimmen, die
  Durchschnittssätze darstellen. Eine um höchstens 5 v.H. geringere bzw. eine um weniger als 5 v.H. höhere Minderung der
  Erwerbsfähigkeit wird von ihnen umfaßt.“
* **§ 10 Abs 1 Z 1:** „Ein Versehrter gilt so lange als Schwerversehrter, als er Anspruch … 1. auf eine Grundrente von mindestens
  50 v.H. der Vollrente hat“ (Z 2 und Abs 3, Schädigungen nach anderen Gesetzen, nicht modelliert).
* **§ 10 Abs 2:** „Dem Schwerversehrten nach Abs. 1 Z. 1 … gebührt zur Grundrente eine Zusatzrente in der Höhe von 20 v.H. der
  Grundrente.“
* **§ 16 Abs 1:** „Hätte der Versehrte Anspruch auf Versehrtenrente und ist zu erwarten, daß die Minderung der
  Erwerbsfähigkeit durch die Folgen des Dienstunfalles oder der Berufskrankheit nicht länger als ein Jahr ab dem Zeitpunkt des
  Eintrittes der Versehrtheit mindestens 20 v.H. beträgt, so ist dem Versehrten ein monatliches Versehrtengeld in der Höhe der
  halben Bemessungsgrundlage zuzuerkennen.“
* **§ 25 Abs 1:** „Bemessungsgrundlage ist der Monatsbezug, der der besoldungsrechtlichen Stellung entspricht, die der Versehrte
  im Zeitpunkt des Eintrittes der Versehrtheit erreicht hat, vermindert um die Kinderzulage.“ (Die Erhöhungen nach Abs 2 und 4
  und die Schlussteile sind nicht modelliert; der Betrag kommt als Eingabe.)

## Geltungsbeginn

Die Fassungen gelten seit: § 7 seit 1. Jänner 2018 (die Vorfassung vom 1. Jänner 2014 ist nicht gelesen), § 8, § 10 und § 16 seit
1. Jänner 2014 (RIS: keine ältere Fassung gelistet). Für einen Sachverhalt vor dem 1. Jänner 2018 gibt `anspruchAbs1Am` `offen`
zurück. Nach dem Text gelten die Funktionen für § 7 (`anspruchAbs1`, `anspruchAbs2`, `anspruchGrundrente`, `grundrente`) nur für
Sachverhalte ab 2018; nur `anspruchAbs1Am` prüft das Datum. Die Funktionen für § 8, § 10 und § 16 kennen kein Datum.
Übergangsbestimmungen (§ 37 Abs 1 bis 6) betreffen Berufskrankheiten vor 1986 und 2013, Witwer, frühere Ehemänner und
eingetragene Partner; sie sind nicht modelliert.

## Rechtsprechung

* VwGH 1. 7. 2004, 99/12/0321 (ECLI:AT:VWGH:2004:1999120321.X02), zu § 7 Abs 1 und Abs 6 (Abs 6 in der Fassung 1979): Der Anspruch auf Grundrente,
  so der Rechtssatz, »auch deren positive Feststellung nach § 7 Abs. 6 leg. cit. voraussetzt«. Das Modell nimmt die Feststellung als Eingabe.
* VwGH 19. 3. 2003, 97/12/0368 (ECLI:AT:VWGH:2003:1997120368.X01), zu § 7: »Der Grad der Behinderung ist mit dem der Minderung
  der Erwerbsfähigkeit nicht gleichzusetzen«. Das Modell rechnet nur mit dem Grad der Minderung der Erwerbsfähigkeit.
* VwGH 6. 3. 1975, 1167/74 (ECLI:AT:VWGH:1975:1974001167.X01), zu § 7 Abs 1 in der älteren Fassung der Dienstpragmatik: »Es ist
  unrichtig, aus einer Dienstunfähigkeit zwingend auf eine - graduell unter Umständen erst zu ermittelnde - Minderung der
  Erwerbsfähigkeit schließen zu können.« Das ist eine Abgrenzung (Dienstunfähigkeit ist nicht der Grad der Minderung); sie
  stammt aus einer älteren Fassung, deshalb nur als Abgrenzung genannt.
* VwGH 22. 2. 2018, Ra 2017/09/0053 (ECLI:AT:VWGH:2018:RA2017090053.L01), zu § 16: Versehrtenrente und Versehrtengeld sind
  ein »civil right« im Verständnis des Art. 6 MRK. Das betrifft das Verfahren, nicht die Höhe; es steht hier nur als Quelle.
* Abfragen (Stand 2. Jänner 2027, `judikatur "Wr UFG 1967 § N" --gericht …`): § 8 und § 10 bei VwGH, LVwG Wien und Justiz, je
  Rechtssatz und Entscheidungstext (`--entscheidungstexte`), und bei VfGH als Rechtssatz: 0 Treffer. § 7: VwGH 7 Treffer, LVwG 3,
  VfGH und Justiz 0. § 16: VwGH 1 Treffer (Ra 2017/09/0053), sonst 0. Gelesen wurden die sieben VwGH-Rechtssätze zu § 7 (nur in der
  Rechtssatzfassung, nicht im Volltext); die drei LVwG-Entscheidungen zu § 7 nur in der Trefferliste.

## Befunde

* Die Grundrente ist in Stufen von zehn v.H. bestimmt (§ 8 Abs 3); jeder gemessene Grad von 5 bis 14 v.H. ergibt dieselbe Stufe wie
  10 v.H., und an der Schwelle von 20 v.H. liegt ein Bereich von 15 bis 19 v.H., in dem der Gesetzestext nicht sagt, ob der
  gemessene Grad oder die Stufe zählt. Dort ist das Ergebnis `offen`.
* Die Vollrente beträgt 66 2/3 v.H. der Bemessungsgrundlage; ist der Betrag nicht glatt in Cent teilbar und rundet das Gesetz
  nicht, sagt das Modell „nicht gerundet“ und keine Zahl.

## Annahmen

* Die Erwerbsfähigkeit ist als ganze Prozentzahl von 0 bis 100 eingegeben. Ein Grad über 100 ist unmöglich und wird so ausgegeben.
* Der Grad von 100 v.H. ist die völlige Erwerbsunfähigkeit des § 8 Abs 2 Z 1 (Lesart; das Gesetz definiert den Begriff nicht).
* Der Dienstunfall, die Berufskrankheit und die Vorschäden des § 7 Abs 2 Z 1 bis 5 sind Eingaben; ihre Begriffe (§ 2) sind nicht
  modelliert. Die Prognose des § 16 ist eine Eingabe.
* Die Bemessungsgrundlage ist eine Eingabe in Cent je Monat; sie ist nach § 25 bereits um die Kinderzulage vermindert.

## Nicht modelliert

* § 2 (Begriffe Dienstunfall, Berufskrankheit, Versehrtheit): Eingaben.
* § 37 Abs 1 und 6 (Berufskrankheiten, die erst durch die Novellen 1986 und 2012 gelten; Geldleistungen dann nur auf Antrag,
  von einem bestimmten Monat an): nicht modelliert. Für solche Fälle gibt das Modell den Anspruch ohne Antragsregel aus, das ist
  nicht das Ergebnis des Gesetzes.
* § 32 Abs 3 bis 5 (Verweigerung von Leistungen bei Fehlen eines triftigen Grundes oder nach Ermessen, nach nachweislicher Belehrung):
  nicht modelliert.
* § 16 Abs 1 Satz 2 (während des Versehrtengelds keine Versehrtenrente und keine vorläufige Rente, § 15): das Modell trennt die
  beiden Leistungen nicht; die Antwort zur Rente gilt nur, wenn die Minderung voraussichtlich länger als ein Jahr dauert.
* Kinderzulage (§ 12, Fassung ab 6. 12. 2024) nicht modelliert.
* Verordnungen unter diesem Gesetz, die im RIS daneben stehen: die Festsetzung des Behandlungsbeitrags für Patienten der allgemeinen Gebührenklasse (Wien, 20000285) und die Tuberkulose-Reihenuntersuchungsverordnung (Wien, 20000616). Beide sind nicht gelesen; nach ihrem Titel betreffen sie den Behandlungsbeitrag von Spitalspatienten und Reihenuntersuchungen, nicht die Rente.
* § 7 Abs 3 (Vergleich aller Schädigungen), Abs 5 (Beginn des Monats), Abs 6 Satz 2 bis 4 und Abs 7 (Antrag, Amts wegen).
* § 9 (Erhöhung, Herabsetzung, Entziehung), § 10 Abs 1 Z 2 und Abs 3 (Zusatzrente bei Vorschäden), § 11 (entfallen), § 13
  (aufgehoben), § 14 (mehrfache Schädigung), § 15 (vorläufige Versehrtenrente).
* § 12 (Kinderzulage, Fassung ab 6. 12. 2024) und § 17 bis § 24 (Hinterbliebene, Fassung ab 6. 12. 2024 in Teilen).
* § 16 Abs 2 und 3 (Dauer des Versehrtengelds in vollen Monaten, Zuerkennung).
* § 25 Abs 2 bis 4 (Nebengebühren, Dienstabwesenheit, Erhöhungen nach Jahren): nicht gerechnet; die Bemessungsgrundlage ist eine Eingabe.
* § 26 und § 29 bis § 31, § 33 bis § 36 (Sonderzahlung, Übertragung, Übergang des Schadenersatzes, Fälligkeit, Meldepflicht,
  Ersatz, Verjährung), § 38 und § 39.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7, 8, 10, 16 Wr UFG 1967 (Versehrtenrente, Zusatzrente, Versehrtengeld) | `wr_ufg_vollrente_zwei_drittel`, `anspruch_15_bis_19_offen`, `stufe_grenzen_50`, `wr_ufg_stufe_monoton`

namespace AustrianLawLean.WrUFG.Versehrtenrente

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Ergebnis einer Leistung: ein Betrag in Cent, oder der Grund, warum es keinen gibt.

* @nicht-modelliert p25/abs2: Nebengebühren und Dienstabwesenheit im Bemessungszeitraum; die Bemessungsgrundlage ist Eingabe.
* @nicht-modelliert p25/abs1: Die Bemessungsgrundlage ist Eingabe (Monatsbezug minus Kinderzulage); der Besoldungsbezug rechnet das Modell nicht.
* @nicht-modelliert p25/abs2a: Nebengebühren fortgezahlt; Bemessungszeitraum nicht gerechnet.
* @nicht-modelliert p25/abs3: Nachteile aus der Dienstordnung 1994 und § 40c der Besoldungsordnung 1994 bleiben außer Betracht; nicht gerechnet, weil die Bemessungsgrundlage Eingabe ist.
* @nicht-modelliert p25/abs4: Änderung der Bemessungsgrundlage mit dem Gehalt; die Tabelle der Schlussteile steht nicht im Modell.
-/
inductive Ergebnis where
  /-- Betrag in Cent je Monat. -/
  | betrag (cent : Nat)
  /-- Der Tatbestand ist nicht erfüllt; es wird keine Zahl ausgegeben. -/
  | kein_anspruch
  /-- Nicht entschieden. -/
  | offen
  /-- Die Teilung ergibt keinen ganzen Cent und das Gesetz rundet nicht. -/
  | nicht_gerundet
  /-- Die Eingabe ist unmöglich (Grad über 100 v.H.). -/
  | unmoeglich
  deriving DecidableEq, Repr

/-- § 8 Abs 3: die Stufe (durch zehn teilbar), in die der gemessene Grad `m` fällt. Ein Grad von höchstens 5 v.H. weniger
und weniger als 5 v.H. mehr gehört zu ihr: `m` liegt in `[stufe - 5, stufe + 4]`. 

* @key p8/abs3
-/
def stufe (m : Nat) : Nat := ((m + 5) / 10) * 10

/-- Schwelle `s` in v.H. (§ 7 Abs 1: 20; Abs 2: 10 und 20; Abs 4: 50; die Grenze des § 10 Abs 1 Z 1 läuft nicht hier, weil die Grundrente nach der Stufe bemessen wird). Der Gesetzestext sagt nicht, ob der
gemessene Grad `m` oder die Stufe des § 8 Abs 3 die Schwelle erreicht (Lesart). Beide Lesarten: `ja` ab `s`, bei der Stufe schon ab
`s - 5`, bei dem gemessenen Grad erst ab `s`. Daher: unterhalb `s - 5` `nein`, zwischen `s - 5` und `s` `offen`, sonst die Feststellung
`f`. Die Feststellung (§ 7 Abs 6) ist eine Eingabe: ein `nein` schlägt auch das `offen` der Lesart. 

* @key p7/abs1/satz1
-/
def schwelle (m s : Nat) (f : Wertung) : Wertung :=
  if m + 5 < s then nein
  else if m < s then und offen f
  else f

/-- § 7 Abs 1 (Grundrente ab 20 v.H. über drei Monate) mit der Feststellung des Dienstunfalls (§ 7 Abs 6). 

* @key p7/abs1
-/
def anspruchAbs1 (mdeDrei : Nat) (festgestellt : Wertung) : Wertung :=
  schwelle mdeDrei 20 festgestellt

/-- Geltungsbeginn der Fassung des § 7 (1. Jänner 2018). -/
def fassung7Ab : Datum := ⟨2018, 1, 1⟩

/-- § 7 Abs 1 am Stichtag: vor dem Geltungsbeginn der Fassung ist das Ergebnis `offen` (die Vorfassung ist nicht gelesen). -/
def anspruchAbs1Am (stichtag : Datum) (mdeDrei : Nat) (festgestellt : Wertung) : Wertung :=
  if Datum.lt stichtag fassung7Ab then offen else anspruchAbs1 mdeDrei festgestellt

/-- § 7 Abs 2 (Grundrente ab 10 v.H., wenn die Gesamtminderung mit den Vorschäden 20 v.H. erreicht). `mdeGesamt` ist die Gesamtminderung
nach § 7 Abs 2 Z 1 bis 5 (Eingabe). 

* @key p7/abs2
-/
def anspruchAbs2 (mdeDrei mdeGesamt : Nat) (festgestellt : Wertung) : Wertung :=
  und (schwelle mdeDrei 10 ja) (schwelle mdeGesamt 20 festgestellt)

/-- Grundrente nach § 7 Abs 1 oder 2, und bei einer Berufskrankheit nach § 2 Z 11 lit b (Abs 4) nur ab 50 v.H. Abs 1 und 2 gelten
dann nicht (`abweichend`). `bkLitB` ist eine Tatsache, kein Voreinstellwert. 

* @key p7/abs4
* @nicht-modelliert p7/abs6: Die Feststellung ist eine Eingabe; Antrag und Amts wegen (Abs 6 Satz 2 bis 4, Abs 7) stehen nicht im Modell.
* @nicht-modelliert p7/abs3: Vergleich aller Schädigungen, wenn mehrere Gründe zusammentreffen; die Gesamtminderung ist Eingabe.
* @nicht-modelliert p7/abs5: Der Monat, in dem die Grundrente anfällt.
* @nicht-modelliert p7/abs7: Feststellung von Amts wegen oder auf Antrag.
-/
def anspruchGrundrente (bkLitB : Bool) (mdeDrei mdeGesamt : Nat) (festgestellt : Wertung) : Wertung :=
  if bkLitB then schwelle mdeDrei 50 festgestellt
  else oder (anspruchAbs1 mdeDrei festgestellt) (anspruchAbs2 mdeDrei mdeGesamt festgestellt)

/-- § 8 Abs 2 Z 2 und Abs 3, ohne den Anspruch: Vollrente (Grad 100) oder Teilrente (Stufe) in Cent. Die Vollrente sind 66 2/3 v.H.
der Bemessungsgrundlage, die Teilrente der Stufe-Anteil davon, also `stufe m / 100 · 2/3 · bgl = stufe m · bgl / 150`. Geht das nicht
glatt auf, rundet das Gesetz nicht: `nicht_gerundet`. 

* @key p8/abs1
* @key p8/abs2
* @key p8/abs3
-/
def grundrenteErgebnis (bgl m : Nat) : Ergebnis :=
  if 100 < m then .unmoeglich
  else if (stufe m * bgl) % 150 = 0 then .betrag (stufe m * bgl / 150)
  else .nicht_gerundet

/-- Grundrente (§ 7, § 8) mit ihrem Anspruch. 

-/
def grundrente (anspruch : Wertung) (bgl m : Nat) : Ergebnis :=
  match anspruch with
  | .nein => .kein_anspruch
  | .offen => .offen
  | .ja => grundrenteErgebnis bgl m

/-- § 10 Abs 1 Z 1 und Abs 2: Zusatzrente von 20 v.H. der Grundrente, wenn die Grundrente mindestens 50 v.H. der Vollrente ist.
Die Grundrente wird nach der Stufe bemessen (§ 8 Abs 3), also gilt die Schwelle für die Stufe 50 (Grade 45 bis 54). Ohne
Vorschäden gibt es unter der Stufe 50 keine Zusatzrente: Auch Abs 1 Z 2 verlangt eine gesamte Minderung von mindestens 50 v.H. Die Zusatzrente ist 20 v.H. der Grundrente,
also `stufe m · bgl / 750`; geht das nicht glatt auf, `nicht_gerundet`.

`vorschaeden` ist `nein`, wenn es keine früheren Schädigungen im Sinn des § 7 Abs 2 gibt. Nur dann steht fest, dass Abs 2 gilt: „Der Anspruch auf
Zusatzrente nach Abs. 3 schließt den Anspruch auf Zusatzrente nach Abs. 2 aus.“ (§ 10 Abs 4). Abs 3 ist nicht modelliert, also sonst `offen`. 

* @key p10/abs1/z1
* @key p10/abs2
* @nicht-modelliert p10/abs1/z2: Schwerversehrtheit durch Schädigungen nach § 7 Abs 2 Z 1 bis 5.
* @nicht-modelliert p10/abs1/satz1: Einleitung; die Fälle stehen in Z 1 und Z 2.
* @nicht-modelliert p10/abs3: Zusatzrente bei Vorschäden.
* @key p10/abs4
-/
def zusatzrente (grundAnspruch vorschaeden : Wertung) (bgl m : Nat) : Ergebnis :=
  match grundAnspruch with
  | .nein => .kein_anspruch
  | .offen => .offen
  | .ja =>
    if 100 < m then .unmoeglich
    else if vorschaeden ≠ .nein then .offen
    else if stufe m < 50 then .kein_anspruch
    else if (stufe m * bgl) % 750 = 0 then .betrag (stufe m * bgl / 750)
    else .nicht_gerundet

/-- § 16 Abs 1: Versehrtengeld in der Höhe der halben Bemessungsgrundlage, wenn die Minderung nach der Prognose nicht länger als ein
Jahr ab dem Eintritt mindestens 20 v.H. beträgt und der Anspruch auf Versehrtenrente besteht. Ein Nein in einem der beiden Punkte
ergibt „kein Anspruch“. `prognose` ist `ja`, wenn die Minderung voraussichtlich nicht länger als ein Jahr dauert. Halbe Cent gibt es nicht; eine ungerade Bemessungsgrundlage ist `nicht_gerundet`. 

* @key p16/abs1
* @nicht-modelliert p16/abs2: Dauer des Versehrtengelds in vollen Monaten.
* @nicht-modelliert p16/abs3: Zuerkennung von Amts wegen oder auf Antrag.
-/
def versehrtengeld (rente prognose : Wertung) (bgl : Nat) : Ergebnis :=
  match und rente prognose with
  | .ja => if bgl % 2 = 0 then .betrag (bgl / 2) else .nicht_gerundet
  | .nein => .kein_anspruch
  | .offen => .offen

/-! ## Sätze -/

/-- Die Stufe deckt den gemessenen Grad: der Grad liegt höchstens 5 v.H. unter der Stufe und weniger als 5 v.H. über ihr (§ 8 Abs 3). -/
theorem stufe_deckt (m : Nat) : stufe m ≤ m + 5 ∧ m < stufe m + 5 := by
  unfold stufe
  omega

/-- Die Stufe nimmt mit dem Grad nicht ab (Monotonie). -/
theorem wr_ufg_stufe_monoton {m n : Nat} (h : m ≤ n) : stufe m ≤ stufe n := by
  unfold stufe
  omega

/-- Grenze der Stufe 50: ab 45 v.H. gehört der gemessene Grad zur Stufe 50, bei 44 v.H. zur Stufe 40. -/
theorem stufe_grenzen_50 : stufe 44 = 40 ∧ stufe 45 = 50 ∧ stufe 54 = 50 ∧ stufe 55 = 60 := by
  decide

/-- Die Vollrente sind zwei Drittel der Bemessungsgrundlage, wenn die Bemessungsgrundlage durch drei teilbar ist. -/
theorem wr_ufg_vollrente_zwei_drittel (k : Nat) :
    grundrenteErgebnis (3 * k) 100 = .betrag (2 * k) := by
  have h1 : stufe 100 = 100 := by decide
  have h2 : (stufe 100 * (3 * k)) % 150 = 0 := by
    rw [h1]
    omega
  have h3 : stufe 100 * (3 * k) / 150 = 2 * k := by
    rw [h1]
    omega
  unfold grundrenteErgebnis
  simp [h2, h3]

/-- Zwischen 15 und 19 v.H. hängt der Anspruch an der Lesart: `offen`, nicht `nein` und nicht `ja`. -/
theorem anspruch_15_bis_19_offen (m : Nat) (h1 : 15 ≤ m) (h2 : m < 20) :
    anspruchAbs1 m ja = offen := by
  have h3 : ¬ (m + 5 < 20) := by omega
  unfold anspruchAbs1 schwelle
  simp [h3, h2, und]

/-! ## Beispiele (Nicht-Leerheit) -/

/-- Beispiel: Gibt es Vorschäden oder ist das offen, bleibt die Zusatzrente offen (§ 10 Abs 3 und 4). -/
example : zusatzrente ja ja 300000 50 = .offen ∧ zusatzrente ja offen 300000 50 = .offen := by decide

/-- Beispiel: 50 v.H. bei einer Bemessungsgrundlage von 3 000 Euro: die Teilrente sind 1 000 Euro. -/
example : grundrente ja 300000 50 = .betrag 100000 := by decide

/-- Beispiel: Vollrente bei 3 000 Euro sind 2 000 Euro. -/
example : grundrente ja 300000 100 = .betrag 200000 := by decide

/-- Beispiel: 50 v.H. der Vollrente ist Schwerversehrtheit; die Zusatzrente ist 20 v.H. der Grundrente (100 000 Cent → 20 000 Cent). -/
example : zusatzrente ja nein 300000 50 = .betrag 20000 := by decide

/-- Beispiel: Grad 100 bei 3 000 Euro: Zusatzrente 40 000 Cent, also 400 Euro. -/
example : zusatzrente ja nein 300000 100 = .betrag 40000 := by decide

/-- Beispiel: Grad 30 v.H.: ohne Vorschäden keine Zusatzrente; mit Vorschäden offen (§ 10 Abs 1 Z 2 nicht modelliert). -/
example : zusatzrente ja nein 300000 30 = .kein_anspruch ∧ zusatzrente ja ja 300000 30 = .offen := by decide

/-- Beispiel: Grad 44 v.H. (Stufe 40) ohne Vorschäden: nicht Schwerversehrter, keine Zusatzrente. -/
example : zusatzrente ja nein 300000 44 = .kein_anspruch := by decide

/-- Beispiel: Grad 45 v.H. ist Stufe 50; die Grundrente ist dann 50 v.H. der Vollrente, die Zusatzrente 200 Euro. -/
example : zusatzrente ja nein 300000 45 = .betrag 20000 := by decide

/-- Beispiel: Grad 14 v.H. (Stufe 10): kein Anspruch auf Grundrente. -/
example : anspruchAbs1 14 ja = nein := by decide

/-- Beispiel: Grad 20 v.H. mit Feststellung: Anspruch. -/
example : anspruchAbs1 20 ja = ja := by decide

/-- Beispiel: die Feststellung fehlt noch: `offen`. -/
example : anspruchAbs1 30 offen = offen := by decide

/-- Beispiel: 1 Cent Bemessungsgrundlage bei Grad 100: zwei Drittel sind kein ganzer Cent, und das Gesetz rundet nicht. -/
example : grundrenteErgebnis 1 100 = .nicht_gerundet := by decide

/-- Beispiel: Grad 101 v.H. ist unmöglich. -/
example : grundrenteErgebnis 1 101 = .unmoeglich := by decide

/-- Beispiel: Versehrtengeld, wenn die Prognose ja ist: die halbe Bemessungsgrundlage (150 000 Cent bei 300 000). -/
example : versehrtengeld ja ja 300000 = .betrag 150000 := by decide

/-- Beispiel: Versehrtengeld bei ungerader Bemessungsgrundlage: nicht glatt. -/
example : versehrtengeld ja ja 300001 = .nicht_gerundet := by decide

/-- Beispiel: Die Minderung dauert voraussichtlich länger als ein Jahr (Prognose nein): kein Versehrtengeld, auch wenn die Rente offen ist. -/
example : versehrtengeld offen nein 300000 = .kein_anspruch := by decide

/-- Beispiel: Bei offener Rente und offener Prognose bleibt das Versehrtengeld offen. -/
example : versehrtengeld offen offen 300000 = .offen := by decide

/-- Beispiel: Berufskrankheit lit b (Abs 4): 44 v.H. sind unter der Stufe 50 (auch die Stufe reicht nicht): kein Anspruch. -/
example : anspruchGrundrente true 44 44 ja = nein := by decide

/-- Beispiel: Berufskrankheit lit b bei 49 v.H.: nach der Stufe (50) ja, nach dem gemessenen Grad nein: `offen`. -/
example : anspruchGrundrente true 49 49 ja = offen := by decide

/-- Beispiel: Für die Berufskrankheit lit b ist 50 v.H. ja, auch wenn andere Fälle offen wären. -/
example : anspruchGrundrente true 50 50 ja = ja := by decide

/-- Beispiel: Vorschäden (§ 7 Abs 2) bringen 10 v.H. mit 20 v.H. Gesamtminderung: `ja`. -/
example : anspruchAbs2 10 20 ja = ja := by decide

/-- Beispiel: Sachverhalt vor 2018: `offen`, auch wenn der Grad 30 v.H. ist. -/
example : anspruchAbs1Am ⟨2017, 12, 31⟩ 30 ja = offen := by decide

/-- Beispiel: Sachverhalt ab 2018 mit Grad 30 v.H.: `ja`. -/
example : anspruchAbs1Am ⟨2018, 1, 1⟩ 30 ja = ja := by decide

end AustrianLawLean.WrUFG.Versehrtenrente
