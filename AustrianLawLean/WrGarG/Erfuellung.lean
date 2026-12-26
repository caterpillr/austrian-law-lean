import AustrianLawLean.GemeindeAbg.Ausgleichsabgaben
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung
/-!
# Wiener Garagengesetz 2008: Erfüllung der Stellplatzverpflichtung (§§ 48, 49, 51 bis 55, § 62 Abs 10 Wiener Garagengesetz 2008)

Fassung: RIS, Landesrecht Wien, geltende Fassung am 22. Dezember 2026 (Volltext); § 48 `LWI40016501`, § 49 `LWI40001319`,
§ 53 `LWI40016504`, § 51 `LWI40016503` (seit 14. Dezember 2023), § 52 `LWI40014389` (seit 14. Oktober 2020), § 54 `LWI40016505`, § 62 `LWI40001332`.

Zitate:
* **§ 48 Abs 5:** „so ist die dementsprechende Ausgleichsabgabe in der zum Zeitpunkt des Wegfalls oder der Feststellung der Nichtaufrechterhaltung geltenden Höhe vorzuschreiben und zu entrichten.“
* **§ 49:** „Bei Pflichtstellplätzen muss die Anfahrbarkeit des Stellplatzes gewährleistet sein, ohne dass dazu erst ein anderes Fahrzeug durch Dritte entfernt werden muss.“
* **§ 51:** „Die Stellplatzverpflichtung gilt auch dann als erfüllt, wenn die erforderliche Anzahl von Pflichtstellplätzen in entsprechendem Ausmaß außerhalb des Bauplatzes in einem Umkreis von zirka 500 m errichtet wird und die Einstellmöglichkeit vertraglich sichergestellt ist.“
* **§ 52 Abs 2:** „Die Verpflichtung zur Schaffung von Stellplätzen ist insoweit zu erfüllen, als dies auf dem Bauplatz oder Baulos nach den Grundsätzen einer wirtschaftlichen Bebauung möglich und nach den Vorschriften des 2. Teiles dieses Gesetzes zulässig ist.“
* **§ 52 Abs 3:** „Die Herstellung eines Stellplatzes gilt als unwirtschaftlich, wenn die Herstellungskosten den Betrag der durch Verordnung festgesetzten Ausgleichsabgabe übersteigen.“
* **§ 53 Abs 1:** „Ist er oder sie nicht der Grundeigentümer oder die Grundeigentümerin, so haftet dieser oder diese für die Abgabeschuld zur ungeteilten Hand.“
* **§ 62 Abs 10:** „Bestehende vertragliche Sicherstellungen von Einstellmöglichkeiten im Sinne des § 51 bleiben in ihrer Gültigkeit und behördlichen Anerkennung unberührt.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

Die Höhe der Ausgleichsabgabe (§ 54) rechnet `GemeindeAbg.Ausgleichsabgaben.wienAusgleich`, mit dem Einheitssatz der
Verordnung (`wienEinheitssatz`). Beträge in Cent.

## Geltungsbeginn

Ein Stichtag vor dem 14. Dezember 2023 (LGBl. Nr. 37/2023) gibt `none`; anhängige Verfahren bleiben
nach Art. V Abs 1 dieser Novelle beim alten Recht (Eingabe `anhaengig`). Bestehende Sicherstellungen nach § 51 aus der Zeit
vor dem Gesetz (§ 62 Abs 10), soweit behördlich anerkannt, sind die Eingabe `altAnerkannt`.

Keine Rechtsauskunft. Siehe README.

## Rechtsprechung

Abgefragt am 24. Dezember 2026 (Rechtssätze und Trefferlisten im RIS): Norm ‚GaragenG Wr 2008 §48‘ (VwGH 4, LVwG Wien 2
Treffer), ‚§51‘ (VwGH 3, LVwG 1), ‚§52‘ (VwGH 2, LVwG 3) und die Wörter ‚Stellplätze Umkreis 500 m vertraglich
sichergestellt‘ (VwGH 5, LVwG 2). Die Entscheidungsgründe wurden nur zum Teil gelesen.

* **VwGH 31. 7. 2007, 2006/05/0182** (Vorgängerbestimmung § 37 Abs 1 mit derselben Wendung zum Umkreis und zur vertraglichen
  Sicherstellung; die Seite nennt keine ECLI): »Damit wird ein verbindlicher Radius vorgegeben, der für die Bereitstellung von Stellplätzen einzuhalten ist.«
  »Die unscharfe Bezeichnung durch die Einfügung des Wortes "zirka" schafft lediglich die Möglichkeit, diesen Bereich
  geringfügig zu überschreiten.« Zu 940 m sei das nicht mehr der Fall (`umkreis_radius`).
* **LVwG Wien 9. 9. 2015, VGW-111/026/2854/2015** (ECLI:AT:LVWGWI:2015:VGW.111.026.2854.2015): Eine abgelaufene Miete ist
  keine vertragliche Sicherstellung; sie muss für die Dauer der Verpflichtung bestehen. **LVwG Wien 26. 2. 2015,
  VGW-111/077/32445/2014** (ECLI:AT:LVWGWI:2015:VGW.111.077.32445.2014): Eine für eine frühere Eigentümerin und ein früheres
  Bauvorhaben ausgestellte Sicherstellung reicht ohne weiteres nicht (ordentliche Revision zugelassen; nach VwGH
  21. 11. 2017, Ro 2015/05/0009, ist der Eintritt einer Käuferin in die Sicherstellung eine zivilrechtliche Vorfrage; der Ausgang
  des Verfahrens wurde nicht geprüft). Das Modell
  verlangt deshalb in der Eingabe `vertraglichGesichert` eine aufrechte Sicherstellung für dieses Vorhaben.
* **VwGH 9. 10. 2019, Ro 2018/16/0029** (ECLI:AT:VWGH:2019:RO2018160029.J01) gibt § 52 Abs 3 wieder; sein zweiter
  Rechtssatz betrifft § 48 Abs 4 (Offenstehen der Stellplätze außerhalb des Bauplatzes bei der Fertigstellungsanzeige,
  nicht modelliert).

## Befunde

* **„zirka 500 m“ erlaubt nur ein geringfügiges Überschreiten (`umkreis_radius`):** Bis 500 m bejaht das Modell, ab
  940 m verneint es (VwGH 2006/05/0182), dazwischen entscheidet die Wertung, ob das Überschreiten geringfügig ist.
* **Das eigene Auto davor ist kein Hindernis (`eigenes_fahrzeug_davor`):** § 49 verlangt nur, dass nicht „durch Dritte“
  ein Fahrzeug entfernt werden muss; der Hinterstellplatz mit dem eigenen Wagen davor genügt dem Wortlaut.
* **Gleiche Kosten sind nicht unwirtschaftlich (`stellplatzkosten_grenze`):** „übersteigen“: Kosten in Höhe des Abgabebetrags
  halten den Stellplatz wirtschaftlich; erst ein Cent mehr führt zur Ausgleichsabgabe.

## Nicht modelliert

* **§ 52 Abs 1** (Feststellung im Bewilligungsbescheid, Baubeginn bei Beschwerde gegen die Feststellung, Rückzahlung),
  **§ 53 Abs 2** (Verwendung der Erträge), **§§ 55 bis 57** (Bemessung, Fälligkeit, Erstattung), § 58 und § 59.
* Die ‚Grundsätze einer wirtschaftlichen Bebauung‘ und die Zulässigkeit nach dem 2. Teil (Eingaben in § 52 Abs 2).
* Die weiteren Voraussetzungen des § 48 (Entstehen der Pflicht nach Abs 1, Feststellungsbescheid nach Abs 4).

-/
-- Modultabelle: §§ 48 Abs 5, 49, 51, 52 Abs 2 und 3, 53 Abs 1, 62 Abs 10 Wiener Garagengesetz 2008 | `umkreis_radius`, `abgabe_je_fehlendem_stellplatz`

namespace AustrianLawLean.WrGarG.Erfuellung

open AustrianLawLean.Grundlagen AustrianLawLean.Grundlagen.Wertung AustrianLawLean.GemeindeAbg.Ausgleichsabgaben

/-! ## § 49: Anfahrbarkeit -/

/-- Was vor dem Stellplatz steht, wenn man ausfahren will. -/
inductive Zufahrt where
  | frei
  /-- Ein Fahrzeug, das dieselbe Person selbst wegfährt. -/
  | eigenesDavor
  /-- Ein Fahrzeug, das ein Dritter entfernen muss. -/
  | fremdesDavor
  deriving DecidableEq, Repr

/-- § 49: Als Pflichtstellplatz taugt der Platz, wenn kein Dritter erst ein Fahrzeug entfernen muss. -/
def anfahrbar : Zufahrt → Bool
  | .frei => true
  | .eigenesDavor => true
  | .fremdesDavor => false

/-! ## § 51 und § 62 Abs 10: außerhalb des Bauplatzes -/

/-- § 51: Erfüllt außerhalb des Bauplatzes bei vertraglicher Sicherstellung im Umkreis von „zirka 500 m“. Bis 500 m ja; ab
940 m nein (VwGH 2006/05/0182 zur gleichlautenden Vorgängerbestimmung, **Anwendung** auf weitere Entfernungen); dazwischen
die Wertung `geringfuegig`, ob das Überschreiten noch geringfügig ist. § 62 Abs 10 erhält bei bestehenden
Sicherstellungen Gültigkeit und behördliche Anerkennung: `altAnerkannt` ist eine schon vor dem Gesetz behördlich
anerkannte Sicherstellung. Eine nicht anerkannte alte Sicherstellung wird nach der Entfernung geprüft. Annahme: Der Vertrag
deckt die erforderliche Anzahl („in entsprechendem Ausmaß“), und die Stellplätze werden errichtet; beides ist keine Eingabe. -/
def ausserhalb (vertraglichGesichert altAnerkannt : Bool) (entfernungM : Nat) (geringfuegig : Wertung) : Wertung :=
  if !vertraglichGesichert then .nein
  else if altAnerkannt || decide (entfernungM ≤ 500) then .ja
  else if 940 ≤ entfernungM then .nein
  else geringfuegig

/-! ## § 52: Herstellen oder Abgabe -/

/-- § 52 Abs 3: unwirtschaftlich, wenn die Herstellungskosten den Betrag der Ausgleichsabgabe übersteigen. -/
def unwirtschaftlich (herstellungCent abgabeCent : Nat) : Bool := decide (abgabeCent < herstellungCent)

/-- Was für einen verlangten Stellplatz zu tun ist. -/
inductive Erfuellung where
  /-- Der Stellplatz ist herzustellen (§ 52 Abs 2). -/
  | herstellen
  /-- Er ist hergestellt oder nach § 51 außerhalb errichtet: erfüllt. -/
  | erfuellt
  /-- Ausgleichsabgabe zu entrichten (§ 52 Abs 3). -/
  | abgabe
  deriving DecidableEq, Repr

/-- § 52 Abs 2 und 3 für einen Stellplatz: hergestellt oder außerhalb errichtet erfüllt; sonst ist er herzustellen,
soweit auf dem Bauplatz möglich und zulässig **und** nicht unwirtschaftlich, andernfalls ist die Abgabe zu entrichten. -/
def jeStellplatz (hergestellt ausserhalbErrichtet moeglichUndZulaessig : Bool) (herstellungCent abgabeCent : Nat) :
    Erfuellung :=
  if hergestellt || ausserhalbErrichtet then .erfuellt
  else if moeglichUndZulaessig && !unwirtschaftlich herstellungCent abgabeCent then .herstellen
  else .abgabe

/-- § 54 am Stichtag: die Abgabe für die Differenz aus gesetzlich geforderten und vorgesehenen Stellplätzen mit dem am
Stichtag geltenden Einheitssatz `satzCent` (`wienEinheitssatz` ist der Stand vom 7. Dezember 2026; seit wann er gilt, ist
nicht geprüft); `none` vor dem 14. Dezember 2023 oder bei anhängigem Verfahren. -/
def abgabeAm (stichtag : Datum) (anhaengig : Bool) (satzCent gefordert vorgesehen : Nat) : Option Ergebnis :=
  if Datum.lt stichtag ⟨2023, 12, 14⟩ || anhaengig then none
  else wienAusgleich stichtag satzCent gefordert vorgesehen

/-- § 48 Abs 5: fällt ein angerechneter Stellplatz weg und kann die Verpflichtung nicht anders erfüllt werden, oder ist
eine Kompensationsmaßnahme nicht aufrecht, ist die Abgabe in der dann geltenden Höhe vorzuschreiben. `satzCent` ist der
dann geltende Einheitssatz. -/
def wegfallAbgabe (weggefallen : Bool) (andersErfuellbar kompensationAufrecht : Bool) (stellplaetze satzCent : Nat) : Nat :=
  if (weggefallen && !andersErfuellbar) || !kompensationAufrecht then stellplaetze * satzCent else 0

/-! ## § 53 Abs 1: Haftung -/

/-- Wer für die Abgabeschuld einzustehen hat. -/
structure Haftung where
  bauwerber : Bool
  grundeigentuemer : Bool
  neuerEigentuemer : Bool
  neuerBauwerber : Bool
  deriving DecidableEq, Repr

/-- § 53 Abs 1: Der Bauwerber schuldet; ist er nicht Grundeigentümer, haftet dieser zur ungeteilten Hand; bei einem Wechsel
haften auch der neue Eigentümer bzw. der neue Bauwerber. `eigentuemerGleich`: Bauwerber ist selbst Grundeigentümer. -/
def haftende (eigentuemerGleich eigentuemerWechsel bauwerberWechsel : Bool) : Haftung :=
  { bauwerber := true, grundeigentuemer := !eigentuemerGleich,
    neuerEigentuemer := eigentuemerWechsel, neuerBauwerber := bauwerberWechsel }

/-! ## Sätze -/

/-- Ausgewiesen (entfaltet die Definition): Das eigene Fahrzeug davor hindert nicht, ein fremdes, das ein Dritter entfernen muss, hindert. -/
theorem eigenes_fahrzeug_davor : anfahrbar .eigenesDavor = true ∧ anfahrbar .fremdesDavor = false := by decide

/-- Ausgewiesen (entfaltet die Definition): Ohne Vertrag nie erfüllt, auch nicht bei Altbestand oder kurzer Entfernung. -/
theorem ohne_vertrag_nie (a : Bool) (m : Nat) (w : Wertung) : ausserhalb false a m w = .nein := rfl

/-- Bis 500 m ja, darüber nur bei geringfügigem Überschreiten, ab 940 m nie (außer bei einer schon anerkannten alten Sicherstellung). -/
theorem umkreis_radius :
    ausserhalb true false 500 .nein = .ja ∧ ausserhalb true false 501 .offen = .offen ∧
      ausserhalb true false 939 .ja = .ja ∧ ausserhalb true false 940 .ja = .nein ∧
      ausserhalb true true 5000 .nein = .ja := by
  decide

/-- Ab 940 m entscheidet keine Wertung mehr. -/
theorem ab_940_nie (m : Nat) (h : 940 ≤ m) (w : Wertung) : ausserhalb true false m w = .nein := by
  have h1 : ¬ m ≤ 500 := by omega
  simp [ausserhalb, h1, h]

/-- Ausgewiesen (entfaltet die Definition): Gleiche Kosten sind nicht unwirtschaftlich, ein Cent mehr ist es. -/
theorem stellplatzkosten_grenze : unwirtschaftlich 1632000 1632000 = false ∧ unwirtschaftlich 1632001 1632000 = true := by
  decide

/-- Ausgewiesen (entfaltet die Definition): Was schon hergestellt oder außerhalb errichtet ist, ist erfüllt, gleich wie teuer. -/
theorem hergestellt_erfuellt (b m : Bool) (h a : Nat) : jeStellplatz true b m h a = .erfuellt := rfl

/-- Unmöglich oder unwirtschaftlich führt zur Abgabe, sonst ist herzustellen. -/
theorem herstellen_oder_abgabe :
    jeStellplatz false false true 100 200 = .herstellen ∧ jeStellplatz false false true 300 200 = .abgabe ∧
      jeStellplatz false false false 100 200 = .abgabe ∧ jeStellplatz false true false 300 200 = .erfuellt := by
  decide

/-- Zwei fehlende Stellplätze kosten zweimal den Einheitssatz von 16.320 Euro. -/
theorem abgabe_je_fehlendem_stellplatz :
    abgabeAm ⟨2026, 12, 24⟩ false wienEinheitssatz 5 3 = some (.betrag 3264000) ∧ abgabeAm ⟨2026, 12, 24⟩ false wienEinheitssatz 3 5 = some (.betrag 0) ∧
      abgabeAm ⟨2023, 12, 13⟩ false wienEinheitssatz 5 3 = none ∧ abgabeAm ⟨2026, 12, 24⟩ true wienEinheitssatz 5 3 = none := by
  decide

/-- Solange der Stellplatz anderweitig erfüllbar ist und keine Maßnahme weggefallen ist, fällt nichts an. -/
theorem wegfall_ohne_abgabe (w : Bool) (n s : Nat) : wegfallAbgabe w true true n s = 0 := by
  simp [wegfallAbgabe]

example : wegfallAbgabe true false true 2 1632000 = 3264000 ∧ wegfallAbgabe false true false 1 1632000 = 1632000 := by
  decide

example : haftende false false false = ⟨true, true, false, false⟩ ∧ haftende true true true = ⟨true, false, true, true⟩ := by
  decide

end AustrianLawLean.WrGarG.Erfuellung
