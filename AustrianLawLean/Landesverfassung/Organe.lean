import AustrianLawLean.Landesverfassung.Tabelle

/-!
# Landesverfassungen: Landtag und Landesregierung, die Doppelrolle Wiens (Art 101 und Art 108 B-VG)

Fassung: RIS, Landesrecht in der geltenden Fassung am 9. Dezember 2026, CC BY 4.0. Dokumentnummern: Art 101 B-VG
`NOR40180899`, Art 108 B-VG `NOR40045817`; Burgenland Art 10 `LBG40022582`, Art 51 `LBG40016841`, Art 53 `LBG40016832`;
Kärnten Art 8 `LKT12003978`, Art 46 `LKT40016063`, Art 49 `LKT40011483`; Niederösterreich Art 8 `LNO40060635`, Art 34
`LNO40025598`, Art 35 `LNO40000266`; Oberösterreich Art 16 `LOO40013592`, Art 42 `LOO40013495`, Art 43 `LOO12008810`;
Salzburg Art 13 `LSB40032351` (ab 1. Jänner 2027; bis dahin `LSB12014064`), Art 34 `LSB40029495`, Art 35 `LSB40019530`; Steiermark Art 10 `LST40020242`, Art 36
`LST40022044`, Art 37 `LST40022045`; Tirol Art 16 `LTI40025275`, Art 44 `LTI40047249`, Art 45 `LTI40025304`; Vorarlberg
Art 15 `LVB40000050`, Art 41 `LVB40000023`; Wien § 10 `LWI40005604`, § 34 `LWI40005628`, § 113 `LWI40005749`, § 114
`LWI40005750`, § 132 `LWI40005781`.

LGBl. Nr. 142/2026 ändert Art 13 Abs 2 und 3 L-VG (Wahlkreise) ab 1. Jänner 2027; Abs 1 (36 Mitglieder) ist wortgleich
(`LSB40032351`). Die Wahlkreise selbst und die Zahl der Unterstützungserklärungen rechnet `SbgLTWO.Wahlvorschlag`. Dass die
neue Fassung die Verteilung der Mandate auf die Wahlbezirke nach der Bürgerzahl (bisher Abs 2 Satz 3) nicht mehr nennt,
ändert hier nichts: die Zahl je Wahlkreis ist dort Eingabe.

## Bundesrecht

* **Art 101 Abs 3 B-VG:** „Die Landesregierung besteht aus dem Landeshauptmann, der erforderlichen Zahl von Stellvertretern und
  weiteren Mitgliedern.“ Die Zahl und die Art der Wahl bestimmen die Länder.
* **Art 108 B-VG:** „Für die Bundeshauptstadt Wien als Land hat der Gemeinderat auch die Funktion des Landtages, der Stadtsenat
  auch die Funktion der Landesregierung, der Bürgermeister auch die Funktion des Landeshauptmannes, der Magistrat auch die
  Funktion des Amtes der Landesregierung und der Magistratsdirektor auch die Funktion des Landesamtsdirektors.“

## Die Landesverfassungen (Zahl der Mitglieder des Landtages und der Landesregierung)

* **Burgenland, Art 10 Abs 1:** „Der Landtag besteht aus 36 Mitgliedern (Landtagsabgeordneten).“ **Art 51 Abs 1:** „Die
  Landesregierung besteht aus dem Landeshauptmann, dem Landeshauptmann-Stellvertreter und drei weiteren Mitgliedern, die den Titel
  Landesrat führen.“ **Art 53 Abs 3:** „Der Landeshauptmann, der Landeshauptmann-Stellvertreter und die übrigen Mitglieder der
  Landesregierung werden vom Landtag in einem Wahlgang gewählt.“
* **Kärnten, Art 8:** „Der Landtag besteht aus 36 Mitgliedern.“ **Art 46 Abs 1:** „Die Landesregierung besteht aus dem
  Landeshauptmann, einem ersten und einem zweiten Landeshauptmann-Stellvertreter sowie mindestens zwei und höchstens vier weiteren
  Mitgliedern (Landesräten).“ **Art 49 Abs 1:** „Die Wahl sämtlicher Mitglieder und Ersatzmitglieder der neuen Landesregierung durch
  den Landtag erfolgt in einem Wahlgang.“
* **Niederösterreich, Art 8 Abs 1:** „Der Landtag besteht aus 56 Abgeordneten.“ **Art 34 Abs 4:** „Die Landesregierung besteht aus
  dem Landeshauptmann, zwei Landeshauptmann-Stellvertretern und sechs Landesräten.“ **Art 35 Abs 6 Satz 1:** „Die Landesräte sind
  nach den Grundsätzen des Verhältniswahlrechtes auf die einzelnen Parteien aufzuteilen und zu wählen.“
* **Oberösterreich, Art 16 Abs 1:** „Der Landtag besteht aus sechsundfünfzig Mitgliedern.“ **Art 42 Abs 2:** „Die Landesregierung
  besteht aus dem Landeshauptmann, zwei Landeshauptmann-Stellvertretern und sechs Landesräten.“ **Art 43 Abs 2 Satz 1:** „Die
  übrigen Mitglieder der Landesregierung werden hierauf vom Landtag nach dem Verhältniswahlrecht wie folgt gewählt“ (der
  Landeshauptmann nach Abs 1 „mit einfacher Stimmenmehrheit“).
* **Salzburg, Art 13 Abs 1:** „Der Landtag besteht aus 36 Mitgliedern.“ **Art 34 Abs 1 Satz 2:** „Die Landesregierung besteht aus dem
  Landeshauptmann, zwei Landeshauptmann-Stellvertretern und vier Landesräten.“ **Art 35 Abs 2 Satz 2:** „Die Wahl der Landesregierung
  erfolgt für jedes ihrer Mitglieder in einem eigenen Wahlgang.“
* **Steiermark, Art 10 Abs 1:** „Der Landtag besteht aus 48 Mitgliedern (Abgeordneten)“. **Art 36 Abs 2 Satz 3:** „Die Gesamtanzahl der
  Mitglieder der Landesregierung muss mindestens sechs und darf höchstens acht betragen.“ **Art 37 Abs 2 Satz 1:** „Die gesamte
  Landesregierung wird vom Landtag in einem Wahlgang gewählt.“
* **Tirol, Art 16 Abs 1:** „Der Landtag besteht aus 36 Abgeordneten.“ **Art 44 Abs 4:** „Die Landesregierung besteht aus dem
  Landeshauptmann, dem ersten und dem zweiten Landeshauptmannstellvertreter sowie mindestens zwei und höchstens fünf weiteren
  Mitgliedern (Landesräten).“ **Art 45 Abs 1:** „Die gesamte Landesregierung wird vom Landtag in einem Wahlgang gewählt.“
* **Vorarlberg, Art 15 Abs 2 Satz 2:** „Er besteht aus 36 Mitgliedern.“ **Art 41 Abs 2:** „Die Landesregierung besteht aus dem
  Landeshauptmann, dem Landesstatthalter (Landeshauptmannstellvertreter) und fünf weiteren Mitgliedern (Landesräten). Der Landtag kann
  die Zahl der Landesräte durch Beschluss ändern. Ein solcher Beschluss bedarf der Mehrheit von zwei Dritteln der abgegebenen Stimmen.“
  **Art 41 Abs 3:** „Die Wahl des Landeshauptmannes und des Landesstatthalters erfolgt in je einem eigenen Wahlgang. In einem dritten
  Wahlgang erfolgt die Wahl der Landesräte.“
* **Wien, § 10 Abs 2:** „Ihre Zahl beträgt 100.“ (die Mitglieder des Gemeinderates). **§ 113 Abs 1 Satz 1:** „Der Gemeinderat der Stadt
  Wien ist auch Landtag für Wien.“ **§ 114 Abs 1:** „Der Bürgermeister ist auch Landeshauptmann, der Stadtsenat auch Landesregierung und
  der Magistratsdirektor auch Landesamtsdirektor für Wien im Sinne des Bundes-Verfassungsgesetzes. Der Wiener Magistrat ist für Wien auch
  Amt der Landesregierung.“ **§ 132 Abs 1 Satz 1:** „Die nach den Zuständigkeitsbestimmungen des Bundes-Verfassungsgesetzes sich ergebende
  Vollziehung des Landes (selbständiger Wirkungsbereich des Landes) übt in Wien der Stadtsenat als Landesregierung aus.“ **§ 34 Abs 1:**
  „Im Gemeinderat vertretene Wahlparteien haben nach Maßgabe ihrer Stärke Anspruch auf Vertretung im Stadtsenat.“ **§ 34 Abs 3:** „Die
  Zahl der Stadträte muß mindestens neun und darf höchstens fünfzehn betragen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt: `ris.py judikatur "B-VG Art99" --gericht Vfgh` (11 Treffer, zehn gezeigt) und `ris.py judikatur "B-VG Art108" --gericht Vfgh`
(6 Treffer, nur die Normenlisten gelesen; keine Entscheidung zur Doppelrolle selbst erkennbar). Ein VfGH-Rechtssatz hat keine
Rechtssatznummer (RS-Nummer) wie die der ordentlichen Gerichte; angegeben sind Geschäftszahl, ECLI und die Nummer der Sammlung.
* **VfGH WI-15/91** (11. 6. 1992, `ECLI:AT:VFGH:1992:WI15.1991`, VfSlg 13076, Wahlanfechtung der Landesregierung Oberösterreich): »Über die Zahl der Mitglieder der einzelnen Landesregierungen und über die Art ihrer Wahl sagt das B-VG nichts aus. Zur Regelung all dieser Fragen sind somit die Landesverfassungsgesetzgeber zuständig.« Das trägt, dass die Tabellen dieses Moduls je Land verschieden sein dürfen. Derselbe Rechtssatz nennt als Modifizierung in Oberösterreich »Landeshauptmann - Mehrheitswahl; übrige
  Mitglieder der Landesregierung - Verhältniswahl«.

## Befunde

* **Die Länder bestimmen Zahl und Wahl der Landesregierung selbst (`regierung_min_le_max`):** In den acht Ländern außer Wien reicht der Rahmen
  von fünf Mitgliedern (Burgenland fest fünf, zugleich die Untergrenze in Kärnten und Tirol) bis neun (Niederösterreich und Oberösterreich fest
  neun; sonst höchstens sieben in Kärnten und Salzburg, höchstens acht in Tirol und Steiermark); Wien hat 9 bis 15 Stadträte (ohne den Bürgermeister).
  Jede Spanne ist in sich geordnet (Mindestzahl höchstens Höchstzahl).
* **Nur Wien hat 100 Mitglieder im Landtag (`wien_hat_den_groessten_landtag`):** Alle anderen Landtage haben 36, 48 oder 56 Mitglieder.
  Der Wiener Landtag ist der Gemeinderat (`Wien.alsLandesorgan`), also dasselbe Gremium.
* **Drei Länder wählen die Landesregierung (zumindest zum Teil) nach Verhältniswahlrecht (`proporz_nur_wien_noe_ooe`):** Wien (Anspruch
  der Wahlparteien nach Stärke im Stadtsenat), Oberösterreich (der Landeshauptmann mit einfacher Stimmenmehrheit, die übrigen Mitglieder nach
  Verhältniswahlrecht) und Niederösterreich (Landeshauptmann und die beiden Landeshauptmann-Stellvertreter in eigenen Wahlgängen mit einfacher
  Mehrheit, nur die Landesräte nach den Grundsätzen des Verhältniswahlrechtes, Art 35 Abs 4 bis 6). Die anderen sechs Länder wählen in einem, in drei oder in so vielen Wahlgängen, wie die
  Landesregierung Mitglieder hat (`Wahlmodus`). „Proporz“ ist hier definiert als: Der Wortlaut nennt Verhältniswahlrecht oder Anspruch
  nach Stärke; der Begriff steht nicht in den Landesverfassungen. Ob die Verhältniswahl wirklich zur Zusammensetzung nach Parteistärke
  führt, rechnet das Modell nicht (Wahlzahl nach Art 43 Oö. L-VG, § 96 Wiener Gemeindewahlordnung 1996: nicht gelesen).
* **Wien: das Gremium und das Amt sind dasselbe (`Wien.alsLandesorgan`, `Wien.alsGemeindeorgan`):** Art 108 B-VG und § 114 WStV
  ordnen jedem der fünf Gemeindeorgane (Gemeinderat, Stadtsenat, Bürgermeister, Magistrat, Magistratsdirektor) genau ein Landesorgan zu und
  umgekehrt (Umkehrbarkeit: `Wien.alsGemeindeorgan_alsLandesorgan`, `Wien.alsLandesorgan_alsGemeindeorgan`).

**Annahmen:** (1) Die Zahl „Mitglieder der Landesregierung“ zählt den Landeshauptmann mit, außer in Wien, wo § 34 Abs 3 WStV nur die
Zahl der Stadträte nennt (`Bezug.stadtraeteOhneBuergermeister`); ob der Bürgermeister selbst dem Stadtsenat angehört, wurde nicht
gelesen. (2) Vorarlberg: Die Zahl ist nach dem Wortlaut sieben, aber der Landtag kann die Zahl der Landesräte mit Zweidrittelmehrheit
ändern (`Groesse.aenderbarDurchLandtag`). (3) Die Mitglieder des Landtages sind die gesetzliche Zahl; die tatsächlich besetzten Mandate
(Ersatzmitglieder, Karenz) sind nicht modelliert.

## Nicht modelliert

* Wahlverfahren, Wahlbehörden, Mandatsverteilung (Landtagswahlordnungen, `NRWO` als Vergleich für den Nationalrat), Ersatzmitglieder der
  Landesregierung (Kärnten Art 49), Abwahl durch Misstrauensantrag (Oö. L-VG Art 44), Bezüge, Unvereinbarkeit.
* Die Wahl des Wiener Bürgermeisters (§§ 31 ff. WStV, nicht gelesen) und die Gemeinde- und Landesverwaltung Wiens im Einzelnen
  (Magistrat, Bezirke).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Art 101 Abs 3, Art 108 B-VG (nur verwiesen); Landtag und Landesregierung in den neun Landesverfassungen (Zahl der Mitglieder, Rahmen, Wahlmodus: Verhältniswahlrecht oder Wahlgänge), VfGH WI-15/91 | `regierung_min_le_max`, `wien_hat_den_groessten_landtag`, `proporz_nur_wien_noe_ooe`, `regierung_kleiner_als_landtag`, `groessenurteil_drei_ausgaenge`

namespace AustrianLawLean.Landesverfassung.Organe

open Grundlagen
open Tabelle

/-- Zahl der Mitglieder des Landtages je Land (die Länder regeln sie je selbst, VfGH WI-15/91 zur Landesregierung sinngemäß; B-VG
    Art 95 Abs 1 verlangt nur Wahl nach Verhältniswahl). In Wien ist der Landtag der Gemeinderat (§ 10 Abs 2 iVm § 113 Abs 1
    WStV). -/
def landtagsmitglieder : Land → Zelle Nat
  | .burgenland => zelle (some 36) "Art 10 Abs 1 Bgld. L-VG" "LBG40022582" 2020 7 9
  | .kaernten => zelle (some 36) "Art 8 K-LVG" "LKT12003978" 1997 1 1
  | .niederoesterreich => zelle (some 56) "Art 8 Abs 1 NÖ LV 1979" "LNO40060635" 2022 6 1
  | .oberoesterreich => zelle (some 56) "Art 16 Abs 1 Oö. L-VG" "LOO40013592" 2013 3 30
  | .salzburg => zelle (some 36) "Art 13 Abs 1 Sbg. L-VG 1999" "LSB40032351" 1999 4 27
  | .steiermark => zelle (some 48) "Art 10 Abs 1 Stmk. L-VG 2010" "LST40020242" 2016 8 19
  | .tirol => zelle (some 36) "Art 16 Abs 1 Tiroler Landesordnung 1989" "LTI40025275" 1989 3 1
  | .vorarlberg => zelle (some 36) "Art 15 Abs 2 Vlbg. LV" "LVB40000050" 2008 5 21
  | .wien => zelle (some 100) "§ 10 Abs 2 iVm § 113 Abs 1 WStV" "LWI40005604" 2014 1 1

/-- Wie die Mitglieder der Landesregierung gezählt werden: mit dem Landeshauptmann, oder in Wien die Stadträte (ohne den
    Bürgermeister, § 34 Abs 3 WStV). -/
inductive Bezug where
  /-- Alle Mitglieder einschließlich des Landeshauptmannes. -/
  | einschliesslichLandeshauptmann
  /-- Nur die Stadträte (Wien, § 34 Abs 3 WStV). -/
  | stadtraeteOhneBuergermeister
  deriving DecidableEq, Repr

/-- Die zulässige Zahl der Mitglieder der Landesregierung: Mindest- und Höchstzahl, eine feste Zahl hat beide gleich. -/
structure Groesse where
  /-- Mindestzahl. -/
  min : Nat
  /-- Höchstzahl. -/
  max : Nat
  /-- Was gezählt wird. -/
  bezug : Bezug
  /-- Kann der Landtag die Zahl ändern (Vorarlberg, Art 41 Abs 2 Satz 2 und 3 LV)? Dann gilt die Zahl nur, solange er sie nicht
      geändert hat. -/
  aenderbarDurchLandtag : Bool := false
  deriving Repr

/-- Zahl der Mitglieder der Landesregierung je Land (Art 101 Abs 3 B-VG: „der erforderlichen Zahl von Stellvertretern und weiteren
    Mitgliedern“). Burgenland: Landeshauptmann, Landeshauptmann-Stellvertreter, drei Landesräte (5); Kärnten: Landeshauptmann, erster
    und zweiter Stellvertreter, zwei bis vier Landesräte (5 bis 7); Niederösterreich: ein Landeshauptmann, zwei Stellvertreter,
    sechs Landesräte (9); Oberösterreich ebenso (9); Salzburg: Landeshauptmann, zwei Stellvertreter, vier Landesräte (7); Steiermark:
    6 bis 8 Gesamtzahl; Tirol: Landeshauptmann, erster und zweiter Stellvertreter, zwei bis fünf Landesräte (5 bis 8); Vorarlberg:
    Landeshauptmann, Landesstatthalter, fünf Landesräte (7, änderbar); Wien: 9 bis 15 Stadträte. -/
def regierungGroesse : Land → Zelle Groesse
  | .burgenland =>
    zelle (some ⟨5, 5, .einschliesslichLandeshauptmann, false⟩)
      "Art 51 Abs 1 Bgld. L-VG (Landeshauptmann, Landeshauptmann-Stellvertreter, drei weitere Mitglieder)" "LBG40016841" 2020 2 17
  | .kaernten =>
    zelle (some ⟨5, 7, .einschliesslichLandeshauptmann, false⟩)
      "Art 46 Abs 1 K-LVG (Landeshauptmann, erster und zweiter Stellvertreter, zwei bis vier Landesräte)" "LKT40016063" 2022 1 1
  | .niederoesterreich =>
    zelle (some ⟨9, 9, .einschliesslichLandeshauptmann, false⟩)
      "Art 34 Abs 4 NÖ LV 1979 (Landeshauptmann, zwei Stellvertreter, sechs Landesräte)" "LNO40025598" 2018 3 22
  | .oberoesterreich =>
    zelle (some ⟨9, 9, .einschliesslichLandeshauptmann, false⟩)
      "Art 42 Abs 2 Oö. L-VG (Landeshauptmann, zwei Stellvertreter, sechs Landesräte)" "LOO40013495" 2014 1 1
  | .salzburg =>
    zelle (some ⟨7, 7, .einschliesslichLandeshauptmann, false⟩)
      "Art 34 Abs 1 Sbg. L-VG 1999 (Landeshauptmann, zwei Stellvertreter, vier Landesräte)" "LSB40029495" 2025 9 1
  | .steiermark =>
    zelle (some ⟨6, 8, .einschliesslichLandeshauptmann, false⟩)
      "Art 36 Abs 2 Stmk. L-VG 2010 (Gesamtanzahl mindestens sechs, höchstens acht)" "LST40022044" 2017 12 23
  | .tirol =>
    zelle (some ⟨5, 8, .einschliesslichLandeshauptmann, false⟩)
      "Art 44 Abs 4 Tiroler Landesordnung 1989 (Landeshauptmann, erster und zweiter Stellvertreter, zwei bis fünf Landesräte)"
      "LTI40047249" 2022 3 26
  | .vorarlberg =>
    zelle (some ⟨7, 7, .einschliesslichLandeshauptmann, true⟩)
      "Art 41 Abs 2 Vlbg. LV (Landeshauptmann, Landesstatthalter, fünf Landesräte; der Landtag kann die Zahl der Landesräte ändern)"
      "LVB40000023" 1999 2 26
  | .wien =>
    zelle (some ⟨9, 15, .stadtraeteOhneBuergermeister, false⟩)
      "§ 34 Abs 3 WStV (Stadträte, mindestens neun, höchstens fünfzehn)" "LWI40005628" 2014 1 1

/-- Das Urteil über eine Zahl von Mitgliedern der Landesregierung. -/
inductive Groessenurteil where
  /-- Die Zahl liegt im zulässigen Rahmen. -/
  | imRahmen
  /-- Die Zahl liegt unter der Mindestzahl. -/
  | unterMindestzahl
  /-- Die Zahl liegt über der Höchstzahl. -/
  | ueberHoechstzahl
  deriving DecidableEq, Repr

/-- Rechenregel: Ist die Zahl `n` der Mitglieder der Landesregierung (im Bezug der Tabelle, `Bezug`) nach dem Wortlaut der
    Landesverfassung zulässig? -/
def groessenurteil (g : Groesse) (n : Nat) : Groessenurteil :=
  if n < g.min then .unterMindestzahl else if g.max < n then .ueberHoechstzahl else .imRahmen

/-- Wie die Landesregierung gewählt wird (nach dem Wortlaut). -/
inductive Wahlmodus where
  /-- Die Mitglieder der Landesregierung werden zumindest zum Teil nach dem Verhältniswahlrecht gewählt: in Oberösterreich alle außer dem Landeshauptmann
      (Art 43 Abs 1, 2), in Niederösterreich nur die Landesräte (Landeshauptmann und Stellvertreter mit einfacher Mehrheit, Art 35 Abs 4 bis 6). -/
  | verhaeltniswahlrecht
  /-- Die Wahlparteien haben nach ihrer Stärke Anspruch auf Vertretung im Stadtsenat (Wien, § 34 Abs 1 WStV). -/
  | anspruchNachStaerke
  /-- Die gesamte Landesregierung wird in einem Wahlgang gewählt (Burgenland, Kärnten, Steiermark, Tirol). -/
  | einWahlgang
  /-- Jedes Mitglied wird in einem eigenen Wahlgang gewählt (Salzburg). -/
  | jedesMitgliedEigenerWahlgang
  /-- Landeshauptmann, Landesstatthalter und Landesräte in drei Wahlgängen (Vorarlberg). -/
  | dreiWahlgaenge
  deriving DecidableEq, Repr

/-- Die Art der Wahl der Landesregierung je Land. -/
def regierungswahl : Land → Zelle Wahlmodus
  | .burgenland => zelle (some .einWahlgang) "Art 53 Abs 3 Bgld. L-VG" "LBG40016832" 2015 6 1
  | .kaernten => zelle (some .einWahlgang) "Art 49 Abs 1 K-LVG" "LKT40011483" 2018 4 1
  | .niederoesterreich => zelle (some .verhaeltniswahlrecht) "Art 35 Abs 4 bis 6 NÖ LV 1979" "LNO40000266" 2015 1 1
  | .oberoesterreich => zelle (some .verhaeltniswahlrecht) "Art 43 Abs 2 Oö. L-VG" "LOO12008810" 1998 3 28
  | .salzburg => zelle (some .jedesMitgliedEigenerWahlgang) "Art 35 Abs 2 Sbg. L-VG 1999" "LSB40019530" 2017 6 15
  | .steiermark => zelle (some .einWahlgang) "Art 37 Abs 2 Stmk. L-VG 2010" "LST40022045" 2017 12 23
  | .tirol => zelle (some .einWahlgang) "Art 45 Abs 1 Tiroler Landesordnung 1989" "LTI40025304" 1999 1 1
  | .vorarlberg => zelle (some .dreiWahlgaenge) "Art 41 Abs 3 Vlbg. LV" "LVB40000023" 1999 2 26
  | .wien => zelle (some .anspruchNachStaerke) "§ 34 Abs 1 WStV" "LWI40005628" 2014 1 1

/-- Definition („Proporz“ im Sinn dieses Moduls, ausgewiesen): Der Wortlaut nennt Verhältniswahlrecht oder Anspruch nach Stärke. -/
def proporzartig : Wahlmodus → Bool
  | .verhaeltniswahlrecht => true
  | .anspruchNachStaerke => true
  | _ => false

/-- Ist die Landesregierung des Landes nach dem Wortlaut proporzartig zusammengesetzt? Fehlt die Angabe, `false`
    (kein Land hat hier keine Angabe, siehe `proporz_nur_wien_noe_ooe`). -/
def istProporz (l : Land) : Bool :=
  match (regierungswahl l).wert with
  | some m => proporzartig m
  | none => false

/-! ## Sätze -/

/-- Jede Spanne der Landesregierung ist geordnet: Mindestzahl höchstens Höchstzahl. -/
theorem regierung_min_le_max (l : Land) (g : Groesse) (h : (regierungGroesse l).wert = some g) : g.min ≤ g.max := by
  cases l <;> simp [regierungGroesse, zelle] at h <;> subst h <;> decide

/-- Wien hat den größten Landtag (100 Mitglieder, Gemeinderat); jeder andere Landtag hat weniger. -/
theorem wien_hat_den_groessten_landtag (l : Land) (h : l ≠ .wien) :
    ∃ n, (landtagsmitglieder l).wert = some n ∧ n < 100 := by
  cases l <;> simp [landtagsmitglieder, zelle] at h ⊢

/-- Proporzartig zusammengesetzt sind nach dem Wortlaut genau Wien, Niederösterreich und Oberösterreich. -/
theorem proporz_nur_wien_noe_ooe (l : Land) :
    istProporz l = true ↔ (l = .wien ∨ l = .niederoesterreich ∨ l = .oberoesterreich) := by
  cases l <;> decide

/-- Die Höchstzahl der Landesregierung liegt in jedem Land unter der Zahl der Mitglieder des Landtages (Größenordnung; die Mitglieder der
    Landesregierung müssen nach Art 101 Abs 2 B-VG nur zum Landtag wählbar sein, nicht ihm angehören). -/
theorem regierung_kleiner_als_landtag (l : Land) (g : Groesse) (h : (regierungGroesse l).wert = some g) :
    ∃ m, (landtagsmitglieder l).wert = some m ∧ g.max < m := by
  cases l <;> simp [regierungGroesse, landtagsmitglieder, zelle] at h ⊢ <;> subst h <;> decide

/-- Beispiel: Oberösterreich, sieben Mitglieder wären zu wenige (die feste Zahl ist neun). -/
example : groessenurteil ⟨9, 9, .einschliesslichLandeshauptmann, false⟩ 7 = .unterMindestzahl := by decide

/-- Beispiel: Steiermark, sieben Mitglieder liegen im Rahmen von sechs bis acht. -/
example : groessenurteil ⟨6, 8, .einschliesslichLandeshauptmann, false⟩ 7 = .imRahmen := by decide

/-- Beispiel: Tirol, neun Mitglieder wären zu viele (höchstens acht). -/
example : groessenurteil ⟨5, 8, .einschliesslichLandeshauptmann, false⟩ 9 = .ueberHoechstzahl := by decide

/-- Alle drei Ausgänge des Urteils kommen vor (Nicht-Leerheit). -/
theorem groessenurteil_drei_ausgaenge :
    groessenurteil ⟨5, 8, .einschliesslichLandeshauptmann, false⟩ 4 = .unterMindestzahl ∧
    groessenurteil ⟨5, 8, .einschliesslichLandeshauptmann, false⟩ 5 = .imRahmen ∧
    groessenurteil ⟨5, 8, .einschliesslichLandeshauptmann, false⟩ 9 = .ueberHoechstzahl := by
  decide

/-- Beispiel: Wien, zehn Stadträte im Rahmen von neun bis fünfzehn (§ 34 Abs 3 WStV). -/
example : groessenurteil ⟨9, 15, .stadtraeteOhneBuergermeister, false⟩ 10 = .imRahmen := by decide

end AustrianLawLean.Landesverfassung.Organe
