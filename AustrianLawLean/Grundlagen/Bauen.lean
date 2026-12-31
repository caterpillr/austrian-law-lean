/-!
# Gemeinsame Typen für das Bauen am eigenen Grund (Landesrecht)

Das Baurecht ist Landessache; jedes der neun Länder hat eine eigene Bauordnung. Damit die Länder
im Vergleich (`Bauordnung.lean`) dieselbe Frage beantworten, gibt es hier die gemeinsamen Typen:

* `Vorhaben`: fünf typische Vorhaben auf dem eigenen Grundstück (Gartenhaus, Schwimmbecken,
  Photovoltaikanlage, Carport, Einfriedung) mit ihren Maßen,
* `Lage`: die Umstände des Grundstücks (Widmung, Schutzzone, Abstände …). Unbestimmte Begriffe wie
  Ortsbild oder Nachbarrechte sind keine Rechenwerte, sondern Parameter,
* `Verfahren`: was das Baurecht verlangt (Bewilligung, Anzeige, Mitteilung oder nichts).

**Maßeinheiten** (alles `Nat`): Längen in Zentimetern (`meter 2` sind 2 m), Flächen in
Quadratdezimetern (`qm 12` sind 12 m²), Rauminhalte in Litern (`kubikmeter 40` sind 40 m³),
Leistungen in Watt (`kilowatt 15` sind 15 kW). So sind auch Grenzen wie 2,50 m oder 0,30 m exakt.

**Ehrlichkeit:** „Das Baurecht verlangt hier nichts“ (`Verfahren.frei`) ist eine Aussage des
Gesetzes. Was ein Land nicht regelt oder das Modell nicht abbildet, ist `none` (siehe
`Bauordnung.verfahren`), nie `frei`. `frei` heißt außerdem nur „keine Bewilligung, Anzeige oder
Mitteilung nach der Bauordnung“: Raumordnung, Naturschutz, Elektrizitätsrecht, Nachbarrecht und die
inhaltlichen Bauvorschriften gelten weiter.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Gemeinsame Typen: Vorhaben, Lage, Verfahren (Maße in cm, dm², Liter, Watt) | `Lage.hausgarten`

namespace AustrianLawLean.Grundlagen.Bauen

/-- Quadratmeter als Quadratdezimeter (Einheit der Flächen in diesem Modell). -/
def qm (n : Nat) : Nat := 100 * n

/-- Meter als Zentimeter (Einheit der Längen und Höhen). -/
def meter (n : Nat) : Nat := 100 * n

/-- Kubikmeter als Liter (Einheit der Rauminhalte). -/
def kubikmeter (n : Nat) : Nat := 1000 * n

/-- Kilowatt als Watt (Einheit der Leistung). -/
def kilowatt (n : Nat) : Nat := 1000 * n

/-- Flächenwidmung des Grundstücks (grob). `baulandSondergebiet` ist eine Unterart des Baulands, die
    einzelne Länder gesondert behandeln (etwa Niederösterreich). -/
inductive Widmung
  | bauland
  | baulandSondergebiet
  | gruenflaecheHausgarten
  | gruenland
  | sonstige
  deriving DecidableEq, Repr

/-- Bauland im weiteren Sinn (auch Sondergebiet). -/
def Widmung.istBauland : Widmung → Bool
  | .bauland | .baulandSondergebiet => true
  | _ => false

/-- Eine Photovoltaikanlage. `leistung` in Watt (Engpassleistung bzw. Nennleistung; Wien und
    Niederösterreich sagen Engpassleistung, die Steiermark kWp: das Modell unterscheidet das nicht),
    `hoehe` in cm (Gesamthöhe der Anlage über Dach oder Gelände), `dachparallel`: bei Anbringung an
    einem Bauwerk in die Dach- oder Wandfläche eingefügt oder höchstens 30 cm parallel dazu und nicht
    darüber hinausragend. -/
structure Photovoltaik where
  leistung : Nat
  aufBauwerk : Bool
  hoehe : Nat
  dachparallel : Bool
  deriving DecidableEq, Repr

/-- Die fünf Vorhaben. Annahmen: Das Gartenhaus ist ein Gebäude, das nicht Wohnzwecken dient
    (Gartenhäuschen, Gerätehütte; Geschoße, Ebenerdigkeit und Anbau stehen in `Lage`); Flächen sind
    die, die das jeweilige Gesetz misst (im Burgenland die Brutto-Grundfläche aller Geschoße, in Kärnten
    und Wien die Grundfläche); das Schwimmbecken ist ein
    festes, nicht in einem Gebäude liegendes Becken; der Carport ist ein offenes Schutzdach
    (Flugdach) über einem Stellplatz. -/
inductive Vorhaben
  /-- Gartenhaus: Grundfläche (dm²), Höhe (cm), längste Seite (cm), an mindestens drei Seiten von
      außen zugänglich (erreichbar: freistehend oder höchstens an einer Seite angebaut; auch ein
      geschlossenes Häuschen ist zugänglich, es muss nicht offen gebaut sein). -/
  | gartenhaus (grundflaeche hoehe laengsteSeite : Nat) (dreiSeitenZugaenglich : Bool)
  /-- Schwimmbecken: Rauminhalt (Liter), Wasserfläche (dm²), Tiefe (cm), Höhe des obersten Abschlusses
      über dem angrenzenden Gelände (cm). -/
  | schwimmbecken (volumen wasserflaeche tiefe hoeheUeberGelaende : Nat)
  /-- Photovoltaikanlage. -/
  | photovoltaik (p : Photovoltaik)
  /-- Carport (Schutzdach, Flugdach): überdeckte Fläche (dm²) und Höhe (cm). -/
  | carport (flaeche hoehe : Nat)
  /-- Einfriedung: Höhe (cm), Sockelhöhe (cm), `mauerartig`: als Mauer, Holzwand oder gleichartig
      ausgebildet (also nicht Zaun oder Hecke in Leichtbauweise). -/
  | einfriedung (hoehe sockelhoehe : Nat) (mauerartig : Bool)
  deriving DecidableEq, Repr

/-- Die Umstände des Grundstücks. Alle Felder sind ausdrücklich anzugeben (keine Vorgabewerte);
    `Lage.hausgarten` ist ein Beispielwert für den gewöhnlichen Hausgarten im Bauland. -/
structure Lage where
  /-- Flächenwidmung. -/
  widmung : Widmung
  /-- Schutzzone, Ortsbildschutzgebiet, geschütztes Altortgebiet (unbestimmter Begriff: wird nicht
      berechnet, sondern vorgegeben). -/
  schutzzone : Bool
  /-- Grünland-Schutzgebiet (Wien). -/
  gruenlandSchutzgebiet : Bool
  /-- Gebiet mit Bausperre. -/
  bausperre : Bool
  /-- Das Vorhaben liegt in der Höhenlage des angrenzenden Geländes. -/
  gelaendegleich : Bool
  /-- Abstand zur nächsten Nachbargrenze in cm. -/
  nachbarabstand : Nat
  /-- Unmittelbar bebaubare Fläche (Wien). -/
  unmittelbarBebaubar : Bool
  /-- Das Vorhaben liegt im vorderen Bauwich bei Wohngebäuden (Niederösterreich). -/
  vordererBauwich : Bool
  /-- Die Einfriedung ist gegen öffentliche Verkehrsflächen, Friedhöfe oder Grundflächen für
      öffentliche Zwecke gerichtet. -/
  gegenOeffentlicheFlaeche : Bool
  /-- Von allgemein zugänglichen Bereichen einsehbar (Niederösterreich, Ortsbild). -/
  einsehbar : Bool
  /-- Die Anlage unterliegt einer elektrizitätsrechtlichen Anzeige- oder Bewilligungspflicht. -/
  elektrizitaetsrecht : Bool
  /-- Die Anlage unterliegt einer eisenbahn-, gewerbe-, bergbau-, luftfahrt-, schifffahrts- oder
      abfallrechtlichen Regelung (Wien). -/
  sonstigesFachrecht : Bool
  /-- Abstandsflächen und Mindestabstände werden eingehalten. -/
  abstandsflaechenEingehalten : Bool
  /-- Die Erleichterung für „ein“ Vorhaben dieser Art je Wohnung oder Wohngebäude wurde schon
      genutzt (Gartenhütte, Nebenanlage, überdachter Stellplatz). -/
  erleichterungSchonGenutzt : Bool
  /-- Das Vorhaben (Gartenhaus, Carport) ist an ein Gebäude angebaut, nicht freistehend. Wo ein Land
      nur „freistehende“ Bauten freistellt (Oberösterreich § 26 Z 11, Burgenland § 16 Abs 3 Z 3),
      gilt die Freistellung dann nicht. -/
  angebaut : Bool
  /-- Das Gartenhaus oder Schutzdach hat nur ein Geschoß (kein Keller, kein Obergeschoß). Oberösterreich
      (§ 25 Abs 1 Z 9, § 26 Z 11), Salzburg (§ 2 Abs 2 Z 1) und die Steiermark (§ 4 Z 47) verlangen das. -/
  eingeschossig : Bool
  /-- Es steht zu ebener Erde, nicht angehoben oder versenkt (Oberösterreich § 26 Z 11, Steiermark § 4 Z 47). -/
  ebenerdig : Bool
  /-- Geschoßhöhe in cm (Steiermark § 4 Z 47: bis 3,0 m). -/
  geschosshoehe : Nat
  /-- Die Photovoltaikanlage ist in die Dach- oder Wandfläche eingefügt (Salzburg § 2 Abs 4 Z 1 lit a). -/
  eingefuegt : Bool
  /-- Die Photovoltaikanlage liegt auf einem Flachdach (Salzburg § 2 Abs 4 Z 1 lit c). -/
  aufFlachdach : Bool
  /-- Abstand der Anlage auf dem Flachdach zum aufgehenden Mauerwerk in cm (Salzburg: mindestens 1 m). -/
  mauerabstand : Nat
  /-- Gesamte Abstellfläche für Kraftfahrzeuge auf dem Grundstück samt der neuen, in dm² (Steiermark § 20
      Z 2 und § 21 Abs 1 Z 2 lit b). -/
  abstellflaechenGesamt : Nat
  deriving DecidableEq, Repr

/-- Beispielwert: gewöhnlicher Hausgarten im Bauland, ohne Schutzzone und Sonderfälle, 5 m von der
    Nachbargrenze, einsehbar, Abstandsflächen eingehalten, Erleichterung noch nicht genutzt, freistehend
    (nicht angebaut). -/
def Lage.hausgarten : Lage :=
  { widmung := .bauland, schutzzone := false, gruenlandSchutzgebiet := false, bausperre := false,
    gelaendegleich := true, nachbarabstand := meter 5, unmittelbarBebaubar := true,
    vordererBauwich := false, gegenOeffentlicheFlaeche := false, einsehbar := true,
    elektrizitaetsrecht := false, sonstigesFachrecht := false,
    abstandsflaechenEingehalten := true, erleichterungSchonGenutzt := false, angebaut := false,
    eingeschossig := true, ebenerdig := true, geschosshoehe := 250, eingefuegt := false,
    aufFlachdach := false, mauerabstand := 0, abstellflaechenGesamt := 0 }

/-- Was das Baurecht verlangt. -/
inductive Verfahren
  /-- Baubewilligung (Bescheid nach Bauverhandlung oder im ordentlichen Verfahren). -/
  | bewilligung
  /-- Baubewilligung im vereinfachten Verfahren (Niederösterreich, Steiermark). -/
  | bewilligungVereinfacht
  /-- Bauanzeige: Anzeige vor Baubeginn, die Behörde kann die Ausführung untersagen. -/
  | anzeige
  /-- Mitteilung oder Meldung vor Baubeginn, ohne Bewilligungs- oder Anzeigeverfahren. -/
  | mitteilung
  /-- Weder Bewilligung noch Anzeige noch Mitteilung nach der Bauordnung. -/
  | frei
  deriving DecidableEq, Repr

/-- Ist eine Baubewilligung (auch im vereinfachten Verfahren) nötig? -/
def Verfahren.istBewilligung : Verfahren → Bool
  | .bewilligung | .bewilligungVereinfacht => true
  | _ => false

/-- Ist wenigstens eine Anzeige oder Mitteilung nötig (ohne Bewilligung)? -/
def Verfahren.istMeldung : Verfahren → Bool
  | .anzeige | .mitteilung => true
  | _ => false

end AustrianLawLean.Grundlagen.Bauen
