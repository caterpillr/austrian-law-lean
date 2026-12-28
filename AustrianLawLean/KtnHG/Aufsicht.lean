import AustrianLawLean.KtnHG.Bewilligung

/-!
# Kärntner Heimgesetz (K-HG): Aufsicht, Mängel, Schließung und Überprüfungsorgane (§§ 19, 19a K-HG)

Fassung: RIS, Landesrecht Kärnten, Fassung vom 27. Dezember 2026 (CC BY 4.0). Gesetzesnummer `10000206`, StF LGBl Nr 7/1996.
§ 19 `LKT40017112`, § 19a `LKT40017113`, Artikel II LGBl Nr 90/2022 in Anlage 1 (`LKT40019530`). § 19 und § 19a in der geltenden
Fassung gelten seit 12. November 2022; die Vorfassungen (`LKT40011764`, `LKT40011765`) sind im Modell nicht abgebildet, für frühere
Tage geben die Funktionen mit Stichtag `none`. Sie verlangten beim Zutritt nur die Einsicht in Verträge und befristeten die Bestellung
der Überprüfungsorgane nicht.

Zitate (wörtlich nach dem RIS-Text):
* **§ 19 Abs 2 K-HG:** „Die Landesregierung hat die Einhaltung der Bestimmungen dieses Gesetzes sowie der auf Grund dieses Gesetzes erlassenen Verordnungen und Bescheide in regelmäßigen Abständen, mindestens jedoch alle zwei Jahre, an Ort und Stelle zu überprüfen.“ „Wird der Zutritt verwehrt, so darf dieser durch die Ausübung unmittelbarer Befehls- und Zwangsgewalt erwirkt werden.“
* **§ 19 Abs 3 K-HG:** „In begründeten Fällen darf diese Frist auf Antrag des Trägers vor ihrem Ablauf um höchstens zwei Jahre verlängert werden.“ „Werden die Mängel innerhalb der festgelegten Frist nicht behoben, so hat die Landesregierung den Betrieb der Einrichtung oder von Teilen der Einrichtung nach § 1 Abs. 1 bis zur Beseitigung der Mängel durch Bescheid zu untersagen.“
* **§ 19 Abs 4 K-HG:** „Werden Einrichtungen nach § 1 Abs. 1 ohne Bewilligung oder abweichend von der Bewilligung betrieben, so hat die Landesregierung die Schließung der Einrichtung mit Bescheid zu verfügen.“
* **§ 19 Abs 5 K-HG:** „Die Untersagung oder Schließung ist jedoch mit sofortiger Wirkung auszusprechen, wenn die Pflege oder Betreuung so mangelhaft ist, dass daraus Gefahr für das Leben oder die Gesundheit von Bewohnern entsteht.“
* **§ 19 Abs 6 K-HG:** „Mit der Untersagung des Betriebes einer Einrichtung oder von Teilen einer Einrichtung (Abs. 3) oder mit der Schließung einer Einrichtung ist jede weitere Aufnahme von Bewohnern untersagt.“
* **§ 19 Abs 8 K-HG:** „In den Fällen des Abs. 5 letzter Satz oder des Abs. 7 hat die Landesregierung überdies die Öffentlichkeit in geeigneter Form zu informieren.“
* **§ 19a Abs 1 K-HG:** „Die Bestellung zum Überprüfungsorgan (§ 19 Abs. 4c) hat durch schriftlichen Bescheid der Landesregierung befristet für drei Jahre zu erfolgen.“
* **§ 19a Abs 5 K-HG:** „Er wird mit dem Einlangen der Verzichtserklärung bei der Behörde unwiderruflich und, sofern in der Verzichtserklärung nicht ein späterer Zeitpunkt angegeben ist, wirksam.“
* **Art II Abs 4 LGBl Nr 90/2022:** „Im Zeitpunkt des Inkrafttretens dieses Gesetzes bestehende Bestellungen zum Überprüfungsorgan gemäß § 19a K-HG treten drei Jahre nach Inkrafttreten dieses Gesetzes außer Kraft.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Annahmen (Lesarten):
(1) Der Abstand von zwei Jahren zählt ab der letzten Überprüfung. Ob ein Ende an einem freien Tag auf den nächsten Werktag rückt, sagt
    der Text nicht: Gerechnet werden das rechnerische Ende und das Ende nach § 33 Abs 2 AVG; dazwischen ist die Antwort offen.
(2) Ob „höchstens zwei Jahre“ bei wiederholter Verlängerung je Verlängerung oder insgesamt ab der ersten Frist gilt, sagt der Text
    nicht. Überschreitet die neue Frist die ursprüngliche um mehr als zwei Jahre, nicht aber die zuletzt geltende, ist die Antwort offen.
(3) Eine Frist „innerhalb“ derer die Mängel zu beheben sind, ist bis einschließlich ihres letzten Tages offen für die Behebung.
(4) Am dritten Jahrestag der Bestellung sagt der Text nicht, ob die Befristung schon abgelaufen ist: Die Antwort ist offen.

## Rechtsprechung

Abgefragt im RIS am 27. Dezember 2026 unter der RIS-Abkürzung ‚HeimG Krnt 1996‘ (VwGH und LVwG). Zu § 19:

* VwGH 29. 1. 2010, 2008/10/0101 (ECLI:AT:VWGH:2010:2008100101.X02), zu § 19 Abs 3: »Bei aus pflegefachlicher Sicht erforderlichen Maßnahmen, die sich ohne wesentliche Vorarbeiten umsetzen lassen, kann auch der Auftrag zur sofortigen Durchführung angemessen sein«. Die Frist kann also am Tag des Auftrags enden (`untersagung_sofortauftrag`).
* VwGH 27. 1. 2003, 2002/10/0226, zu § 19 Abs 4 (frühere Fassung): Die Schließung eines Heimes untersagt nicht, weiterhin nicht mehr
  als drei familienfremde Personen in der Familie unterzubringen. Das Aufnahmeverbot im Modell meint die Aufnahme in die Einrichtung.
* VwGH 29. 1. 2010, 2008/10/0109, zu § 19 Abs 3: Ein bereits vor dem Bescheid erfüllter Auftrag zur Mängelbehebung verletzt den
  Adressaten nicht in Rechten (Auflagen, nicht die Untersagung).
* LVwG Kärnten 4. 2. 2019, KLVwG-2363/14/2018 (ECLI:AT:LVWGKA:2019:KLVwG.2363.14.2018): eine Strafsache nach § 20 K-HG; das Gericht hält fest, dass nach der Schließung eines Betriebs jede weitere Aufnahme nach § 19 Abs 6 untersagt war.
* VwGH 14. 9. 2004, 2003/10/0258 (ECLI:AT:VWGH:2004:2003100258.X01), zur Schließung nach § 19 Abs 4 in einer früheren Fassung des Gesetzes (Anzeige nach § 18a alt); auf die heutige Fassung nicht übertragen.

Die übrigen Rechtssätze zu § 19 betreffen den Personalstand (§ 7) oder frühere Fassungen; keiner legt Abs 2, 5, 6 Satz 2 oder § 19a aus.

## Geltungsbeginn

§§ 19 und 19a gelten in der abgebildeten Fassung seit 12. November 2022 (LGBl Nr 90/2022). Art II Abs 4 dieses Gesetzes befristet
die damals bestehenden Bestellungen (`bestellungsEnde`). Funktionen mit Stichtag geben für frühere Tage `none`; die Folgen einer
Maßnahme (Abs 4 bis 6 und 8) lauteten in der Vorfassung gleich und nehmen keinen Stichtag.

## Befunde

* **Spätestens alle zwei Jahre (`ueberpruefung_grenze_ktnheim`):** Nach einer Überprüfung am 2. März 2026 ist der 2. März 2028 noch im
  Abstand, der 3. März 2028 nicht mehr.
* **Nur Gefahr erzwingt die sofortige Wirkung (ausgewiesen, `wirkung_sofort_gdw`):** Sonst ist ein angemessener Zeitpunkt festzusetzen.
* **Alte Bestellungen endeten am 12. November 2025 (`altbestellung_ende`).**
* **Teiluntersagung (`ausziehen_teil_offen`, `aufnahme_teil`):** Ob Auszug und Aufnahmeverbot auch den nicht untersagten Teil
  treffen, lässt Abs 6 offen.

## Nicht modelliert

Die Durchführung der Überprüfung (Abs 4b, 4c), die Kosten der Maßnahmen bei Gefahr im Verzug und die Vorsorge für Bewohner
(Abs 6 Satz 3 und die Sicherstellung der Unterbringung in Satz 2, Abs 7), die Empfänger der Verständigung (Abs 4 Satz 2, Abs 8 Satz 1), Gelöbnis, Dienstabzeichen und
Dienstausweis (§ 19a Abs 2 und 6 bis 9).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 19 und 19a K-HG (Aufsicht, Mängel, Schließung; Landesrecht Kärnten) | `ueberpruefung_grenze_ktnheim`, `verlaengerung_wiederholt`, `untersagung_nie_vor_fristende`, `untersagung_sofortauftrag`, `aufnahme_teil`, `ausziehen_teil_offen`, `altbestellung_ende`

namespace AustrianLawLean.KtnHG.Aufsicht

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Wertung.Wertung (und oder nicht ofBool)
open AustrianLawLean.Grundlagen.Fristende (fristendeAvg33)
open AustrianLawLean.Grundlagen.WertungSchnittstelle (Verfeinerbar)

/-- Seit diesem Tag gelten § 19 und § 19a in der abgebildeten Fassung (LGBl Nr 90/2022). -/
def inkraft2022 : Datum := ⟨2022, 11, 12⟩

/-! ## Überprüfung und Zutritt (Abs 2) -/

/-- Ist `heute` noch bis zum Ende `ende`? `ja` bis zum rechnerischen Tag, `nein` nach dem verschobenen (§ 33 Abs 2 AVG),
    dazwischen `offen` (Annahme 1). -/
def bisEnde (ende heute : Datum) : Wertung :=
  if Datum.le heute ende then .ja
  else if Datum.lt (fristendeAvg33 ende) heute then .nein else .offen

/-- § 19 Abs 2 Satz 1 K-HG: Liegt `heute` noch im Höchstabstand von zwei Jahren seit der letzten Überprüfung? `nein` heißt: Die
    nächste Überprüfung ist überfällig. `none` vor dem 12. November 2022. -/
def ueberpruefungImAbstand (letzte heute : Datum) : Option Wertung :=
  if Datum.le inkraft2022 heute then some (bisEnde (letzte.plusJahre 2) heute) else none

/-- **Grenze:** Zwei Jahre nach dem 2. März 2026 ist der 2. März 2028 (ein Donnerstag) der letzte Tag. Nach einer Überprüfung am
    3. März 2025 ist das Ende der 3. März 2027; vor dem 12. November 2022 sagt das Modell nichts. -/
theorem ueberpruefung_grenze_ktnheim :
    ueberpruefungImAbstand ⟨2026, 3, 2⟩ ⟨2028, 3, 2⟩ = some .ja ∧
      ueberpruefungImAbstand ⟨2026, 3, 2⟩ ⟨2028, 3, 3⟩ = some .nein ∧
      ueberpruefungImAbstand ⟨2025, 3, 3⟩ ⟨2027, 3, 3⟩ = some .ja ∧
      ueberpruefungImAbstand ⟨2025, 3, 3⟩ ⟨2027, 3, 4⟩ = some .nein ∧
      ueberpruefungImAbstand ⟨2020, 3, 2⟩ ⟨2022, 11, 11⟩ = none := by
  decide +kernel

/-- **Freier Tag:** Endet der Abstand an einem Samstag (7. März 2026 nach der Überprüfung am 7. März 2024), ist der Montag danach offen
    und der Dienstag zu spät. -/
theorem ueberpruefung_wochenende_ktnheim :
    ueberpruefungImAbstand ⟨2024, 3, 7⟩ ⟨2026, 3, 7⟩ = some .ja ∧
      ueberpruefungImAbstand ⟨2024, 3, 7⟩ ⟨2026, 3, 9⟩ = some .offen ∧
      ueberpruefungImAbstand ⟨2024, 3, 7⟩ ⟨2026, 3, 10⟩ = some .nein := by
  decide +kernel

/-- Was die Organe der Aufsicht sehen wollen. -/
inductive Unterlage where
  | vertraege
  | qualitaetsunterlagen
  | sonstige
  deriving DecidableEq, Repr

/-- § 19 Abs 2 Satz 2 K-HG: Muss die Einsicht ermöglicht werden? Verträge und die Unterlagen zur Qualitätsentwicklung nennt der
    Text; für anderes sagt er nur, dass die erforderlichen Auskünfte zu erteilen sind: `offen`. -/
def einsichtPflicht (stichtag : Datum) (u : Unterlage) : Option Wertung :=
  if Datum.le inkraft2022 stichtag then
    some (match u with
      | .vertraege => .ja
      | .qualitaetsunterlagen => .ja
      | .sonstige => .offen)
  else none

example : einsichtPflicht ⟨2027, 1, 4⟩ .qualitaetsunterlagen = some .ja ∧ einsichtPflicht ⟨2027, 1, 4⟩ .vertraege = some .ja ∧
    einsichtPflicht ⟨2027, 1, 4⟩ .sonstige = some .offen ∧ einsichtPflicht ⟨2022, 1, 3⟩ .qualitaetsunterlagen = none := by
  decide

/-- § 19 Abs 2 und 4a K-HG: Ist der Zutritt zu gewähren? Bei Einrichtungen nach § 1 Abs 1 immer (Abs 2); bei Räumlichkeiten, die nicht
    als solche bekannt sind, nur bei begründetem Verdacht eines Betriebs ohne Bewilligung (Abs 4a). -/
def zutrittZuGewaehren (einrichtungNach1 verdachtOhneBewilligung : Wertung) : Wertung :=
  oder einrichtungNach1 verdachtOhneBewilligung

/-- § 19 Abs 2 Satz 4 und Abs 4a letzter Satz: Zwangsgewalt darf nur den verwehrten Zutritt erwirken, der zu gewähren war. -/
def zwangZulaessig (zuGewaehren : Wertung) (verwehrt : Bool) : Wertung :=
  und zuGewaehren (ofBool verwehrt)

/-- **Ohne Verwehrung nie Zwang**, gleich ob der Zutritt zu gewähren ist. -/
theorem zwang_nur_bei_verwehrung (w : Wertung) : zwangZulaessig w false = .nein := by
  cases w <;> rfl

example : zwangZulaessig (zutrittZuGewaehren .nein .ja) true = .ja ∧ zwangZulaessig (zutrittZuGewaehren .nein .nein) true = .nein ∧
    zwangZulaessig (zutrittZuGewaehren .nein .offen) true = .offen ∧ zwangZulaessig (zutrittZuGewaehren .ja .nein) true = .ja := by
  decide

/-! ## Mängel und Untersagung (Abs 3) -/

/-- § 19 Abs 3 Satz 2 K-HG: Darf die Mängelfrist verlängert werden? `urspruenglich`: letzter Tag der zuerst gesetzten Frist; `alt`:
    letzter Tag der zuletzt geltenden; `neu`: letzter Tag der verlängerten. Die Voraussetzungen wie bei den Auflagen (begründeter
    Fall, Antrag vor Ablauf, höchstens zwei Jahre, `Bewilligung.verlaengerungZulaessig`); dazu Annahme 2. -/
def maengelfristVerlaengerung (begruendet : Wertung) (antrag bescheid urspruenglich alt neu : Datum) : Wertung :=
  und (Bewilligung.verlaengerungZulaessig begruendet antrag bescheid alt neu)
    (if Datum.le neu (urspruenglich.plusJahre 2) then .ja else .offen)

/-- **Wiederholte Verlängerung:** Erste Frist 2. März 2026, zuletzt 2. März 2027: eine Verlängerung bis 2. März 2028 ist zulässig,
    bis 2. März 2029 offen (Annahme 2), ohne begründeten Fall nie, nach dem Ablauf beantragt nie. -/
theorem verlaengerung_wiederholt :
    maengelfristVerlaengerung .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ = .ja ∧
      maengelfristVerlaengerung .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2028, 3, 3⟩ = .offen ∧
      maengelfristVerlaengerung .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2029, 3, 3⟩ = .nein ∧
      maengelfristVerlaengerung .nein ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ = .nein ∧
      maengelfristVerlaengerung .ja ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2029, 3, 2⟩ = .offen ∧
      maengelfristVerlaengerung .ja ⟨2027, 3, 3⟩ ⟨2027, 3, 3⟩ ⟨2026, 3, 2⟩ ⟨2027, 3, 2⟩ ⟨2028, 3, 2⟩ = .nein := by
  decide +kernel

/-- § 19 Abs 3 Satz 3 K-HG: Muss die Landesregierung den Betrieb (oder Teile) untersagen? Erst nach Ablauf der Frist (Annahme 3), wenn
    die Mängel nicht innerhalb der Frist behoben wurden (`behobenInFrist`). `behobenBisHeute`: Sie sind am Tag `heute` behoben. Wer erst
    nach der Frist, aber vor dem Bescheid behebt, hat die Voraussetzung des Textes erfüllt, die Untersagung gilt aber nur ‚bis zur
    Beseitigung‘: offen. Ob eine Untersagung am freien Tag nach dem rechnerischen Ende schon geschuldet ist, ist ebenfalls offen. -/
def untersagungPflicht (fristende heute : Datum) (behobenInFrist behobenBisHeute : Wertung) : Option Wertung :=
  if Datum.le inkraft2022 heute then
    some (und (nicht (bisEnde fristende heute))
      (und (nicht behobenInFrist) (if behobenBisHeute = .nein then .ja else .offen)))
  else none

/-- **Nie vor dem Fristende:** Bis zum rechnerischen letzten Tag besteht keine Pflicht zur Untersagung, gleich ob behoben ist. -/
theorem untersagung_nie_vor_fristende (fristende heute : Datum) (inFrist bisHeute : Wertung)
    (hg : Datum.le inkraft2022 heute = true) (h : Datum.le heute fristende = true) :
    untersagungPflicht fristende heute inFrist bisHeute = some .nein := by
  cases inFrist <;> cases bisHeute <;> simp [untersagungPflicht, hg, bisEnde, h, und, nicht]

/-- **Auftrag zur sofortigen Durchführung** (VwGH 2008/10/0101): Endet die Frist am Tag des Auftrags (1. März 2027), besteht an
    diesem Tag noch keine Pflicht zur Untersagung, am nächsten Tag schon. -/
theorem untersagung_sofortauftrag :
    untersagungPflicht ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ .nein .nein = some .nein ∧
      untersagungPflicht ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ .nein .nein = some .ja := by
  decide +kernel

example : untersagungPflicht ⟨2027, 3, 3⟩ ⟨2027, 3, 3⟩ .nein .nein = some .nein ∧
    untersagungPflicht ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ .nein .nein = some .ja ∧
    untersagungPflicht ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ .ja .ja = some .nein ∧
    untersagungPflicht ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ .nein .ja = some .offen ∧
    untersagungPflicht ⟨2027, 3, 3⟩ ⟨2027, 3, 4⟩ .offen .nein = some .offen ∧
    untersagungPflicht ⟨2027, 3, 6⟩ ⟨2027, 3, 8⟩ .nein .nein = some .offen ∧
    untersagungPflicht ⟨2022, 3, 3⟩ ⟨2022, 3, 4⟩ .nein .nein = none := by
  decide +kernel

/-! ## Schließung und Wirkung (Abs 4 und 5) -/

/-- § 19 Abs 4 Satz 1 K-HG: Muss die Schließung verfügt werden? Wenn ohne Bewilligung betrieben wird oder abweichend von ihr. -/
def schliessungPflicht (bewilligt : Bool) (abweichend : Wertung) : Wertung :=
  if bewilligt then abweichend else .ja

example : schliessungPflicht false .nein = .ja ∧ schliessungPflicht true .nein = .nein ∧ schliessungPflicht true .ja = .ja ∧
    schliessungPflicht true .offen = .offen := by decide

/-- § 19 Abs 4 Satz 3 K-HG: Ist die Verfügung der Schließung aufzuheben? Wenn der Grund für diese Maßnahme weggefallen ist. Ohne
    verfügte Schließung gibt es nichts aufzuheben (`none`). -/
def aufhebungPflicht (schliessungVerfuegt : Bool) (grundWeggefallen : Wertung) : Option Wertung :=
  if schliessungVerfuegt then some grundWeggefallen else none

example : aufhebungPflicht true .ja = some .ja ∧ aufhebungPflicht true .nein = some .nein ∧
    aufhebungPflicht true .offen = some .offen ∧ aufhebungPflicht false .ja = none := by decide

/-- Wann eine Untersagung oder Schließung wirksam wird. -/
inductive Wirkung where
  | sofort
  | angemessenerZeitpunkt
  | offen
  deriving DecidableEq, Repr

instance : Verfeinerbar Wirkung := Verfeinerbar.flach .offen

/-- § 19 Abs 5 K-HG: Sofortige Wirkung bei einer Pflege oder Betreuung, die Leben oder Gesundheit gefährdet (`gefahr`: diese
    Beurteilung), sonst zu einem angemessenen Zeitpunkt unter Berücksichtigung der Interessen der Bewohner. -/
def wirkung : Wertung → Wirkung
  | .ja => .sofort
  | .nein => .angemessenerZeitpunkt
  | .offen => .offen

/-- **Sofort nur bei Gefahr** (ausgewiesen: entfaltet `wirkung`). -/
theorem wirkung_sofort_gdw (w : Wertung) : wirkung w = .sofort ↔ w = .ja := by
  cases w <;> simp [wirkung]

theorem wirkung_monoton : AustrianLawLean.Grundlagen.WertungSchnittstelle.Monoton wirkung :=
  fun {a b} h => by
    rcases h with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr rfl

example : wirkung .ja = .sofort ∧ wirkung .nein = .angemessenerZeitpunkt ∧ wirkung .offen = .offen := by decide

/-- § 19 Abs 8 Satz 2 K-HG: Muss auch die Öffentlichkeit informiert werden? In den Fällen der sofortigen Wirkung (Abs 5 letzter Satz)
    oder der Sofortmaßnahmen bei Gefahr im Verzug (Abs 7). -/
def oeffentlichkeitZuInformieren (gefahr gefahrImVerzug : Wertung) : Wertung :=
  oder gefahr gefahrImVerzug

example : oeffentlichkeitZuInformieren .nein .ja = .ja ∧ oeffentlichkeitZuInformieren .nein .nein = .nein ∧
    oeffentlichkeitZuInformieren .offen .nein = .offen := by decide

/-! ## Folgen für Aufnahme und Bewohner (Abs 6) -/

/-- Was verfügt wurde. -/
inductive Massnahme where
  /-- Untersagung des ganzen Betriebs (Abs 3). -/
  | untersagungGanz
  /-- Untersagung von Teilen der Einrichtung (Abs 3). -/
  | untersagungTeil
  /-- Schließung (Abs 4). -/
  | schliessung
  deriving DecidableEq, Repr

/-- § 19 Abs 6 Satz 1 K-HG: Ist eine weitere Aufnahme untersagt? Bei Schließung und ganzer Untersagung ja, bei einer
    Teiluntersagung jedenfalls in den untersagten Teil; ob ‚jede weitere Aufnahme‘ auch die anderen Teile trifft, ist offen. -/
def aufnahmeUntersagt (m : Massnahme) (inUntersagtenTeil : Bool) : Wertung :=
  match m with
  | .untersagungGanz => .ja
  | .schliessung => .ja
  | .untersagungTeil => if inUntersagtenTeil then .ja else .offen

/-- **Teiluntersagung:** Aufnahme in den untersagten Teil nie, in den anderen offen. -/
theorem aufnahme_teil :
    aufnahmeUntersagt .untersagungTeil true = .ja ∧ aufnahmeUntersagt .untersagungTeil false = .offen ∧
      aufnahmeUntersagt .schliessung false = .ja ∧ aufnahmeUntersagt .untersagungGanz false = .ja := by
  decide

/-- § 19 Abs 6 Satz 2 K-HG: Muss eine Bewohnerin **ab der Wirksamkeit der Maßnahme** (Abs 5) ausziehen? Die Pflicht trifft den
    Träger, der die Bewohner dazu zu verhalten hat. Die Einrichtung, deren Betrieb untersagt oder die geschlossen ist, ist
    sofort zu verlassen. Bei einer Teiluntersagung trifft das jedenfalls Bewohner des untersagten Teils; für die anderen sagt der Text
    nichts Sicheres. -/
def mussAusziehen (m : Massnahme) (imUntersagtenTeil : Bool) : Wertung :=
  match m with
  | .untersagungGanz => .ja
  | .schliessung => .ja
  | .untersagungTeil => if imUntersagtenTeil then .ja else .offen

/-- **Bei Teiluntersagung offen für den anderen Teil.** -/
theorem ausziehen_teil_offen :
    mussAusziehen .untersagungTeil false = .offen ∧ mussAusziehen .untersagungTeil true = .ja ∧
      mussAusziehen .untersagungGanz false = .ja ∧ mussAusziehen .schliessung false = .ja := by
  decide

/-! ## Überprüfungsorgane (§ 19a) -/

/-- Das Ende einer Bestellung: drei Jahre nach ihrem Tag, für eine am 12. November 2022 bestehende Bestellung drei Jahre nach dem
    Inkrafttreten (Art II Abs 4 LGBl Nr 90/2022). -/
def bestellungsEnde (bestellt : Datum) : Datum :=
  if Datum.lt bestellt inkraft2022 then inkraft2022.plusJahre 3 else bestellt.plusJahre 3

/-- **Alte Bestellungen endeten am 12. November 2025**, eine Bestellung vom 3. März 2024 am 3. März 2027. -/
theorem altbestellung_ende :
    bestellungsEnde ⟨2019, 5, 1⟩ = ⟨2025, 11, 12⟩ ∧ bestellungsEnde ⟨2024, 3, 3⟩ = ⟨2027, 3, 3⟩ ∧
      bestellungsEnde ⟨2022, 11, 12⟩ = ⟨2025, 11, 12⟩ := by
  decide +kernel

/-- § 19a Abs 5 Satz 2 K-HG: Ab welchem Tag wirkt ein schriftlicher Verzicht? Mit dem Einlangen, sofern nicht ein späterer Zeitpunkt
    angegeben ist. -/
def verzichtWirksamAb (eingang : Datum) (angegeben : Option Datum) : Datum :=
  match angegeben with
  | none => eingang
  | some t => if Datum.lt eingang t then t else eingang

example : verzichtWirksamAb ⟨2027, 3, 1⟩ none = ⟨2027, 3, 1⟩ ∧
    verzichtWirksamAb ⟨2027, 3, 1⟩ (some ⟨2027, 4, 1⟩) = ⟨2027, 4, 1⟩ ∧
    verzichtWirksamAb ⟨2027, 3, 1⟩ (some ⟨2027, 2, 1⟩) = ⟨2027, 3, 1⟩ := by decide

/-- § 19a Abs 1 und 3 K-HG: Ist das Organ am Tag `heute` noch bestellt? Die Bestellung endet mit Tod, Widerruf, Verzicht und mit
    Ablauf der Befristung (am Jahrestag offen, Annahme 4). `none` vor dem 12. November 2022. -/
def organBestellt (bestellt heute : Datum) (totOderWiderrufen : Bool) (verzichtAb : Option Datum) : Option Wertung :=
  if Datum.le inkraft2022 heute then
    some (und (ofBool (Datum.le bestellt heute && !totOderWiderrufen && (match verzichtAb with | none => true | some v => Datum.lt heute v)))
      (if Datum.lt heute (bestellungsEnde bestellt) then .ja
       else if Datum.lt (bestellungsEnde bestellt) heute then .nein else .offen))
  else none

/-- **Grenzen der Bestellung** (vom 3. März 2024): am Tag davor ja, am Jahrestag offen, danach nein; Tod, Widerruf oder ein
    wirksamer Verzicht beenden sie sofort; vor dem Inkrafttreten sagt das Modell nichts. -/
theorem organ_grenzen :
    organBestellt ⟨2024, 3, 3⟩ ⟨2027, 3, 2⟩ false none = some .ja ∧
      organBestellt ⟨2024, 3, 3⟩ ⟨2027, 3, 3⟩ false none = some .offen ∧
      organBestellt ⟨2024, 3, 3⟩ ⟨2027, 3, 4⟩ false none = some .nein ∧
      organBestellt ⟨2024, 3, 3⟩ ⟨2026, 1, 1⟩ true none = some .nein ∧
      organBestellt ⟨2024, 3, 3⟩ ⟨2026, 4, 1⟩ false (some ⟨2026, 4, 1⟩) = some .nein ∧
      organBestellt ⟨2024, 3, 3⟩ ⟨2026, 3, 31⟩ false (some ⟨2026, 4, 1⟩) = some .ja ∧
      organBestellt ⟨2030, 1, 1⟩ ⟨2027, 1, 4⟩ false none = some .nein ∧
      organBestellt ⟨2021, 3, 3⟩ ⟨2022, 3, 3⟩ false none = none := by
  decide +kernel

/-- § 19a Abs 4 K-HG: Muss die Bestellung widerrufen werden? Bei schwerer oder wiederholter Pflichtverletzung. -/
def widerrufPflicht (schwer wiederholt : Wertung) : Wertung :=
  oder schwer wiederholt

example : widerrufPflicht .nein .ja = .ja ∧ widerrufPflicht .ja .nein = .ja ∧ widerrufPflicht .nein .nein = .nein ∧
    widerrufPflicht .offen .nein = .offen := by decide

end AustrianLawLean.KtnHG.Aufsicht
