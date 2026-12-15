import AustrianLawLean.Grundlagen.Wertung

/-!
# Vorarlberger Jagdgesetz 1988: Jagdkarte, Gästejagdkarte und jagdliche Verlässlichkeit (§§ 24, 25, 26)

Fassung: RIS, Landesrecht Vorarlberg, geltende Fassung am 15. Dezember 2026. Jagdgesetz (Vorarlberg, 1988),
Gesetzesnummer 20000567, StF LGBl. Nr. 32/1988; zuletzt geändert durch LGBl. Nr. 24/2026. Dokumentnummern der
Einzelbestimmungen (RIS, Liste vom 15. 12. 2026): § 24 `LVB40007394` (gültig ab 01.10.2008; die Fußnote des Gesetzestextes nennt
zuletzt LGBl. Nr. 24/2026, das ist vor einer Freigabe zu prüfen), § 25 `LVB40041909` (08.12.2021), § 26 `LVB40042188` (01.07.2022).

Zitate (wörtlich, gekürzt mit „[…]“):
* **§ 24 Abs 2:** „Eine Jagdkarte kann nur erlangen, wer die jagdliche Eignung (§ 25) und die jagdliche Verlässlichkeit (§ 26)
  besitzt und für die Dauer der Gültigkeit der Jagdkarte eine Jagdhaftpflichtversicherung abgeschlossen hat (Abs. 4). Die
  Jagdkarte ist für mindestens ein, höchstens aber für sechs Jagdjahre auszustellen. Sie gilt für das ganze Land.“
* **§ 24 Abs 3:** „Eine Gästejagdkarte kann nur erlangen, wer die jagdliche Verlässlichkeit (§ 26) besitzt und für die
  Geltungsdauer der Gästejagdkarte eine Jagdhaftpflichtversicherung abgeschlossen hat (Abs. 4). Die Gästejagdkarte darf nur
  im Rahmen einer gemäß § 23 erteilten Jagderlaubnis für bestimmte Jagdgebiete eines Verwaltungsbezirks auf die Dauer von
  höchstens einer Woche ausgestellt werden. Für dieselbe Person darf höchstens dreimal im Jagdjahr eine Gästejagdkarte
  ausgestellt werden.“
* **§ 24 Abs 5 (Satz 1):** „Die Behörde darf die Jagdkarte oder die Gästejagdkarte der antragstellenden Person nur aushändigen,
  wenn sie gleichzeitig die Entrichtung des Jagdförderungsbeitrages nachweist.“
* **§ 24 Abs 6:** „Die Behörde hat die Jagdkarte oder Gästejagdkarte mit Bescheid zu versagen oder zu entziehen, wenn die
  Voraussetzungen gemäß Abs. 2 oder 3 nicht erfüllt sind.“
* **§ 25 Abs 1:** „Als jagdlich geeignet gilt, wer die Jagdprüfung (Abs. 3 und 4) erfolgreich abgelegt hat.“
* **§ 26 (Einleitung und lit a):** „Die jagdliche Verlässlichkeit mangelt Personen, a) die das 18. Lebensjahr noch nicht
  vollendet haben,“
* **§ 26 lit b:** „die aus Gründen der Gesundheit oder einer sonstigen Beeinträchtigung nicht geeignet sind, ein Jagdgewehr
  sicher zu führen,“
* **§ 26 lit c (Auszug):** „die wegen eines Verbrechens, eines Vergehens gegen die Freiheit oder Leib und Leben, welches unter
  Gebrauch von Schusswaffen, Munition oder anderen Explosivstoffen begangen wurde, wegen Diebstahls, Veruntreuung,
  Unterschlagung, Eingriffs in fremdes Jagd- oder Fischereirecht, Tierquälerei, Betruges, Untreue oder Hehlerei zu einer
  Freiheitsstrafe oder einer Geldstrafe von mehr als 180 Tagessätzen verurteilt sind,“
* **§ 26 lit d:** „gegen die ein rechtskräftiges Waffenverbot besteht oder“
* **§ 26 lit e:** „die wegen einer vorsätzlich begangenen Übertretung oder in den letzten fünf Jahren mehr als zweimal wegen
  fahrlässig begangener Übertretungen dieses Gesetzes, die auch ein Jagdgast begehen kann, oder des Tierschutzgesetzes bestraft
  worden sind.“
* **§ 26 Abs 3:** „Umstände gemäß Abs. 1 lit. c schließen die jagdliche Verlässlichkeit für höchstens zehn Jahre, Umstände gemäß
  Abs. 1 lit. e für höchstens fünf Jahre ab Rechtskraft des Urteils oder des Straferkenntnisses aus. Die Behörde hat im Bescheid
  über die Versagung oder Entziehung der Jagdkarte wegen eines solchen Umstandes den Zeitpunkt festzusetzen, bis zu welchem die
  jagdliche Verlässlichkeit ausgeschlossen ist.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: RIS-Suche nach „Jagdkarte Vorarlberg“, Vwgh (15. 12. 2026); zwei Treffer, beide gelesen.
* **VwGH 99/03/0046** (ECLI:AT:VWGH:1999:1999030046.X03): Die Entziehung einer Jagdkarte nach § 24 Abs 5 Vlbg JagdG 1988 ist
  „keine Strafe, sondern eine Administrativentscheidung“. Das ist ein Rechtsprechungssatz zur Einordnung, nicht zum Wortlaut.
  Für das Modell folgt daraus: Die Entziehung ist keine Strafe; die Dauer des Ausschlusses folgt aus § 26 Abs 3 (Fristen ab
  Rechtskraft für die Umstände lit c und lit e).
  Der Treffer 92/03/0238 betrifft § 64 AVG und ist hier nicht einschlägig.

## Befunde

* **Unter 18 gibt es keine Verlässlichkeit, also weder Jagdkarte noch Gästejagdkarte (`unter_18_nein`, `gast_unter_18_nein`):** Die Altersgrenze hängt
  an § 26 lit a, nicht an der Eignung; auch mit bestandener Jagdprüfung scheidet die Karte aus.
* **Die Verlässlichkeit ist eine Wertung nur bei der Gesundheit (`gesundheit_offen_offen`):** Die übrigen Tatbestände des § 26
  sind Tatsachen; die Gesundheit (lit b) bleibt `offen`, wenn niemand sie entscheidet, und lässt die Karte dann offen.
* **Ein feststehender Mangel schlägt offene Wertung (`verurteilt_schlaegt_offen`, `waffenverbot_nein`):** Eine rechtskräftige
  Verurteilung nach lit c innerhalb der zehn Jahre des § 26 Abs 3 oder ein Waffenverbot nach lit d verweigert, auch wenn die
  Gesundheit offen ist (`waffenverbot_schlaegt_offen`). Nach Fristende verweigert die Verurteilung nicht mehr (`frist_abgelaufen_ja`).
* **Die Gästejagdkarte: höchstens eine Woche, höchstens dreimal im Jagdjahr (`gast_konstanten`):** Die Grenzen sind als
  Konstanten festgehalten, das Modell prüft die Zählung nicht.

**Annahmen:** Tatsachen sind Pflichtfelder (keine Voreinstellung). Die Gesundheit (lit b) ist eine Wertung, die der Aufrufer
entscheidet. Die Häufigkeit (lit e: „in den letzten fünf Jahren mehr als zweimal“) gibt der Aufrufer als Tatsache ein. Die
Eignung nach § 25 Abs 2 (anderes Land, EU-Ausbildung) ist als Tatsache „eignung“ übernommen.

## Nicht modelliert

* § 23 (Jagdgäste, Jagderlaubnis) und § 24 Abs 4 (Jagdhaftpflichtversicherung im Einzelnen, Mindestversicherungssummen).
* § 24 Abs 7 und 8 (Mitführen, Mitteilung an andere Länder) und § 25 Abs 3 bis 10 (Jagdprüfungskommission, Wiederholung, Verordnung).
* Die Entziehung im Verfahren (Bescheid, Rückgabe) und die Festsetzung des Zeitpunkts im Bescheid (§ 26 Abs 3 Satz 2). Die Fristen
  selbst gibt der Aufrufer als Tatsache ein (`schwerFristLaeuft`, `vorsatzFristLaeuft`).
* § 26 lit e im Einzelnen (die Zählung der Fahrlässigkeitsübertretungen) und § 24 Abs 5 (Jagdförderungsbeitrag, Tatsache
  `beitragEntrichtet`).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.VbgJagdG.Jagdkarte

open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 26 lit a: Verlässlichkeit mangelt bis zur Vollendung des 18. Lebensjahres. -/
def volljaehrigkeitJagd : Nat := 18

/-- § 24 Abs 2: kleinste Gültigkeit einer Jagdkarte in Jagdjahren. -/
def jahreMin : Nat := 1

/-- § 24 Abs 2: größte Gültigkeit einer Jagdkarte in Jagdjahren. -/
def jahreMax : Nat := 6

/-- § 24 Abs 3: größte Geltungsdauer einer Gästejagdkarte in Tagen (eine Woche). -/
def gastMaxTage : Nat := 7

/-- § 24 Abs 3: höchstens so viele Gästejagdkarten je Person und Jagdjahr. -/
def gastMaxProJahr : Nat := 3

/-- Die Tatsachen und Wertungen über eine Bewerberin oder einen Bewerber. Jedes Feld ist Pflicht, ohne Voreinstellung. -/
structure Bewerber where
  /-- Vollendete Lebensjahre. -/
  lebensjahre : Nat
  /-- § 25: jagdliche Eignung (Jagdprüfung oder Anerkennung nach § 25 Abs 2). -/
  eignung : Bool
  /-- § 24 Abs 2 und 3: Jagdhaftpflichtversicherung für die Dauer der Gültigkeit abgeschlossen (Abs 4). -/
  haftpflicht : Bool
  /-- § 24 Abs 5: Jagdförderungsbeitrag entrichtet. -/
  beitragEntrichtet : Bool
  /-- § 26 lit b: aus Gründen der Gesundheit oder einer sonstigen Beeinträchtigung nicht geeignet, ein Jagdgewehr sicher zu
      führen (Wertung). -/
  gesundheitMangel : Wertung
  /-- § 26 lit c: Verurteilung wegen der dort genannten Taten zu Freiheits- oder Geldstrafe über 180 Tagessätzen. -/
  schwerVerurteilt : Bool
  /-- § 26 Abs 3: die zehn Jahre ab Rechtskraft (Umstände nach lit c) laufen noch. -/
  schwerFristLaeuft : Bool
  /-- § 26 lit d: rechtskräftiges Waffenverbot. -/
  waffenverbotRechtskraeftig : Bool
  /-- § 26 lit e, erster Teil: wegen einer vorsätzlich begangenen Übertretung bestraft. -/
  vorsatzUebertretung : Bool
  /-- § 26 lit e, zweiter Teil: in den letzten fünf Jahren mehr als zweimal wegen fahrlässiger Übertretung bestraft. -/
  mehrfachFahrlaessig : Bool
  /-- § 26 Abs 3: die fünf Jahre ab Rechtskraft (Umstände nach lit e, auch der zweite Teil) laufen noch. -/
  vorsatzFristLaeuft : Bool
  deriving Repr

/-- § 26: Die jagdliche Verlässlichkeit mangelt (`ja`), fehlt nicht (`nein`) oder ist offen (nur bei lit b). -/
def verlaesslichkeitMangelt (b : Bewerber) : Wertung :=
  oder (ofBool (b.lebensjahre < volljaehrigkeitJagd || (b.schwerVerurteilt && b.schwerFristLaeuft)
    || b.waffenverbotRechtskraeftig || ((b.vorsatzUebertretung || b.mehrfachFahrlaessig) && b.vorsatzFristLaeuft)))
    b.gesundheitMangel

/-- § 24 Abs 2: Die Jagdkarte darf ausgestellt werden (`ja`), darf nicht (`nein`) oder ist offen. Feststehende
    Voraussetzungen (Eignung, Haftpflicht, Beitrag) schlagen die offene Wertung. -/
def jagdkarte (b : Bewerber) : Wertung :=
  und (ofBool (b.eignung && b.haftpflicht && b.beitragEntrichtet)) (nicht (verlaesslichkeitMangelt b))

/-- § 24 Abs 3 und 5: Die Gästejagdkarte braucht Verlässlichkeit, Haftpflicht und den Jagdförderungsbeitrag, keine Jagdprüfung. -/
def gaestejagdkarte (b : Bewerber) : Wertung :=
  und (ofBool (b.haftpflicht && b.beitragEntrichtet)) (nicht (verlaesslichkeitMangelt b))

/-- Musterperson: erwachsen, geeignet, versichert, Beitrag bezahlt, kein Mangel, Gesundheit `nein` (keine Beeinträchtigung). -/
def beispiel (lebensjahre : Nat) : Bewerber where
  lebensjahre := lebensjahre
  eignung := true
  haftpflicht := true
  beitragEntrichtet := true
  gesundheitMangel := nein
  schwerVerurteilt := false
  waffenverbotRechtskraeftig := false
  schwerFristLaeuft := false
  vorsatzUebertretung := false
  mehrfachFahrlaessig := false
  vorsatzFristLaeuft := false

/-- § 26 lit a: Unter 18 mangelt die Verlässlichkeit; die Jagdkarte scheidet aus, auch mit bestandener Prüfung. -/
theorem unter_18_nein (b : Bewerber) (h : b.lebensjahre < 18) : jagdkarte b = nein := by
  have hm : verlaesslichkeitMangelt b = ja := by
    unfold verlaesslichkeitMangelt volljaehrigkeitJagd
    have h18 : b.lebensjahre < 18 := h
    simp [h18, ofBool, oder]
  unfold jagdkarte
  rw [hm]
  cases (b.eignung && b.haftpflicht && b.beitragEntrichtet) <;> rfl

/-- § 26 lit a an der Grenze: 17 Jahre nein, 18 Jahre ja (alles andere erfüllt). -/
theorem grenze_achtzehn : jagdkarte (beispiel 17) = nein ∧ jagdkarte (beispiel 18) = ja := by
  decide

/-- § 26 lit a gilt auch für die Gästejagdkarte. -/
theorem gast_unter_18_nein (b : Bewerber) (h : b.lebensjahre < 18) : gaestejagdkarte b = nein := by
  have hm : verlaesslichkeitMangelt b = ja := by
    unfold verlaesslichkeitMangelt volljaehrigkeitJagd
    simp [h, ofBool, oder]
  unfold gaestejagdkarte
  rw [hm]
  cases (b.haftpflicht && b.beitragEntrichtet) <;> rfl

/-- § 26 lit b: Eine offene Gesundheitsfrage lässt die Karte offen. -/
theorem gesundheit_offen_offen : jagdkarte { beispiel 30 with gesundheitMangel := offen } = offen := by
  decide

/-- § 26 lit c, Abs 3: Eine Verurteilung, deren zehn Jahre noch laufen, verweigert die Karte, auch wenn die Gesundheit offen ist. -/
theorem verurteilt_schlaegt_offen :
    jagdkarte { beispiel 30 with schwerVerurteilt := true, schwerFristLaeuft := true, gesundheitMangel := offen } = nein := by
  decide

/-- § 26 Abs 3: Nach Ablauf der zehn Jahre verweigert die Verurteilung nicht mehr (Beispiel 30 Jahre, Gesundheit unbedenklich). -/
theorem frist_abgelaufen_ja :
    jagdkarte { beispiel 30 with schwerVerurteilt := true, schwerFristLaeuft := false } = ja := by
  decide

/-- § 24 Abs 3: Die Gästejagdkarte verlangt 18 Jahre (§ 26 lit a) an der Grenze 17/18. -/
theorem gast_grenze_achtzehn : gaestejagdkarte (beispiel 17) = nein ∧ gaestejagdkarte (beispiel 18) = ja := by
  decide

/-- § 26 lit d: Ein rechtskräftiges Waffenverbot verweigert die Gästejagdkarte und die Jagdkarte. -/
theorem waffenverbot_nein :
    jagdkarte { beispiel 30 with waffenverbotRechtskraeftig := true } = nein ∧
    gaestejagdkarte { beispiel 30 with waffenverbotRechtskraeftig := true } = nein := by
  decide

/-- § 26 lit d: Ein rechtskräftiges Waffenverbot verweigert auch bei offener Gesundheit (lit b). -/
theorem waffenverbot_schlaegt_offen :
    jagdkarte { beispiel 30 with waffenverbotRechtskraeftig := true, gesundheitMangel := offen } = nein := by
  decide

/-- § 25 Abs 1: Ohne Eignung (Jagdprüfung) keine Jagdkarte, auch bei voller Verlässlichkeit. -/
theorem ohne_eignung_nein : jagdkarte { beispiel 30 with eignung := false } = nein := by
  decide

/-- § 24 Abs 3: Die Gästejagdkarte ist auch ohne Jagdprüfung möglich (Beispiel 30 Jahre, `eignung := false`). -/
theorem gast_ohne_eignung_ja : gaestejagdkarte { beispiel 30 with eignung := false } = ja := by
  decide

/-- § 24 Abs 2: Die Gültigkeit einer Jagdkarte liegt zwischen einem und sechs Jagdjahren. -/
theorem jagdjahre_grenzen : jahreMin = 1 ∧ jahreMax = 6 ∧ jahreMin ≤ jahreMax := by decide

/-- § 24 Abs 3: Die Gästejagdkarte gilt höchstens eine Woche (sieben Tage), höchstens dreimal im Jagdjahr. -/
theorem gast_konstanten : gastMaxTage = 7 ∧ gastMaxProJahr = 3 := by decide

end AustrianLawLean.VbgJagdG.Jagdkarte
