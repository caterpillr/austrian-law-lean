import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Kärntner Landessymbolegesetz 2002 (K-LSG): Führung des Landeswappens, Erlöschen, Widerruf, Geldstrafe

Keine Rechtsauskunft. Siehe README.

Fassung: § 5 (`LKT40020256`), § 8 (`LKT40020259`) und § 14 (`LKT40003717`), Gesetzesnummer `20000121` (Landesrecht Kärnten).
Wortlaut aus dem RIS, Fassungen am 31. Dezember 2026. § 5 und § 8 gelten in dieser Fassung seit 1. Mai 2025 (LGBl. Nr. 29/2025,
Artikel II Abs 1). Die frühere Fassung dieser Paragraphen ist nicht gelesen: Für Zeitpunkte vor dem 1. Mai 2025 geben die Funktionen,
die § 5 oder § 8 betreffen, `offen`. Anhängige Verfahren bleiben nach altem Recht (Anl. 3 Abs 2); die Funktionen rechnen nur
Sachverhalte, die nach dem Stichtag liegen, und das Übergangsrecht ist nicht gerechnet.

Modelliert:
* § 5 Abs 1 und 2: das Verbot, das Landeswappen ohne Grundlage zu führen, mit den drei Grundlagen der lit a bis c (`fuehrungVerboten`).
* § 8 Abs 2: das Erlöschen mit dem Tod oder dem Untergang (`erlischt`).
* § 8 Abs 3 lit a bis f: der Widerruf, der zu erfolgen hat (`widerrufPflicht`). Die Tatsachen sind Eingaben, die Wertungen der
  lit a und b bleiben `Wertung`.
* § 14 Abs 2: Geldstrafe bis zu 2180 Euro (`geldstrafeZulaessig`, in Cent).

Nicht modelliert: § 5 Abs 2 zweiter Satz (ähnlich geänderte Form, eine Frage der Gleichheit der Form), § 6 (Verleihung: „darf …
erteilt werden“ auf Antrag, ein Ermessen; die Voraussetzungen lit a und b sind Wertungen, die hier nicht eingegeben werden und
nur als Grundlage `verliehen` in die Funktionen eingehen), § 7 (Umfang, Form und Rundsiegel der Führung, Datenverarbeitung
mit Registern; der Umfang ist eine Angabe im Bescheid), § 8 Abs 1 (Unübertragbarkeit, ein Verbot ohne Rechenregel), § 9 (Untersagung
mit Bescheid bei unbefugter Führung; sie folgt der Bedingung des § 5 Abs 2), § 10 (Verwendung auf Gegenständen, keine Bewilligung),
§§ 11 bis 13 (Landessiegel, Landeshymne: Beschreibung und Zuständigkeit ohne Rechenregel), § 14 Abs 1 und 3 (Tatbestand der Übertretung,
Versuch: Rechtsfolge ohne Zahl), § 15 (Verfall), § 15a (keine landesgesetzlichen Verwaltungsabgaben in diesen Angelegenheiten),
§ 15c (Verweisungen auf USPG und StRG 1968). Verfolgungsverjährung nach VStG ist nicht gerechnet. Die Strafe gilt nur, sofern die Tat nicht gerichtlich strafbar ist;
das ist nicht gerechnet. Alte Bewilligungen (§ 16 Abs 3) zählen als `verliehen`.

## Lesarten (nicht im Wortlaut entschieden)

* **Führung im Sinn des § 3 Abs 1.** Ob eine Handlung Führung ist (Aufdruck auf Briefpapier, Vereinsfahnen, Schilder und so
  weiter), entscheidet der Aufrufer als Wertung `fuehrung`. Die Funktion `fuehrungVerboten` verlangt, dass sie feststeht.
* **Wahlrechtsausschluss und Sitzverlegung wirken nur bei ihrer Personenart.** § 8 Abs 3 lit e nennt natürliche Personen, lit f
  juristische Personen. Die Funktion `wahlrechtOderSitz` liest jeweils nur den zutreffenden Eingang.
* **Tatsachen schlagen Wertungen.** Steht eine Tatsache des § 8 Abs 3 fest, ist der Widerruf `ja`, auch wenn die Wertung der lit a
  oder b offen ist (Satz `krntLSG_widerruf_tatsache_schlaegt_offen`).

## Annahmen

* `Befugnis.organ` gilt nur „im Rahmen ihrer Funktionen“ (§ 5 Abs 1 lit a); ob der Rahmen eingehalten ist, nimmt der Aufrufer
  an und gibt es in `fuehrung` an.
* Alle Tatsachen (Abweichung, Insolvenz, Wahlrechtsausschluss, Sitzverlegung, Tod, Untergang) sind Pflichtfelder: eine Vorgabe gibt es nicht.
* Die Wertungen (Wegfall der Voraussetzungen, Missbrauch zu befürchten) sind Pflichtfelder ohne Voreinstellung.
* Die Geldstrafe ist der verhängte Betrag; eine Untergrenze hat das Gesetz nicht, sie folgt aus dem VStG und ist nicht gerechnet.

## Geltungsbeginn

Fassung von § 5 und § 8 ab 1. Mai 2025. Vor diesem Tag geben `fuehrungVerboten`, `erlischt` und `widerrufPflicht` `offen`.
§ 14 Abs 2 gilt in dieser Fassung seit dem Inkrafttreten 2003 (keine früheren Fassungen im RIS).

## Rechtsprechung

Keine Entscheidung im RIS gefunden: Die Suche nach dem Titel ‚Kärntner Landessymbolegesetz (K-LSG 2002)‘ ergab keinen Rechtssatz
(Vwgh, Lvwg, Vfgh; Abruf 2026-12-30). Die Lesarten oben sind daher nicht gerichtlich bestätigt.

## Befunde

* Ohne Grundlage nach § 5 Abs 1 ist die Führung verboten (`krntLSG_fuehrung_ohne_grundlage`); mit einer der drei Grundlagen nicht.
* Der Widerruf nach § 8 Abs 3 ist eine Pflicht der Landesregierung, kein Ermessen: Steht ein Grund fest, ist er `ja`.
* Der Höchstbetrag der Geldstrafe ist 2180 Euro (218 000 Cent); darüber ist die Strafe nicht zulässig (`krntLSG_geldstrafe_grenze`).

## Stand der Suche

Keine Materialien gelesen. Ob eine frühere Fassung von § 5 und § 8 andere Grundlagen oder Gründe nannte, ist offen.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 5, 8, 14 K-LSG (Landessymbolegesetz Kärnten) | `krntLSG_fuehrung_ohne_grundlage`, `krntLSG_widerruf_tatsache_schlaegt_offen`, `krntLSG_geldstrafe_grenze`

namespace AustrianLawLean.KrntLSG.Landessymbole

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- Beginn der Fassung von § 5 und § 8 (LGBl. Nr. 29/2025, Artikel II Abs 1: Monatserster nach der Kundmachung).
    @nicht-modelliert p8/abs1: Unübertragbarkeit, ein Verbot ohne Rechenregel.
    @nicht-modelliert p14/abs1: Tatbestand der Verwaltungsübertretung mit Wertungen (Führung, unwürdige Verwendung).
    @nicht-modelliert p14/abs3: Versuch ist strafbar, ohne Zahl. -/
def fassungBeginn : Datum := ⟨2025, 5, 1⟩

/-- Gilt die Fassung von 2025 am Tag `stichtag`? -/
def inFassung (stichtag : Datum) : Bool := Datum.le fassungBeginn stichtag

/-- Natürliche oder juristische Person als Träger des Rechts (§ 8 Abs 2 und 3). -/
inductive Traeger where
  | natuerlich
  | juristisch
  deriving DecidableEq, Repr

/-- Die Grundlage, auf der jemand das Landeswappen führen darf (§ 5 Abs 1).
    @key p5/abs1 -/
inductive Befugnis where
  /-- Landesregierung, ihre Mitglieder und die Präsidenten des Landtages im Rahmen ihrer Funktionen (lit a). -/
  | organ
  /-- Behörden, Ämter und Anstalten des Landes, Landtagsamt, Landesrechnungshof (lit b). -/
  | landesdienststelle
  /-- Berechtigung auf Grund eines Landesgesetzes (lit c, erster Fall). -/
  | landesgesetz
  /-- Berechtigung nach einer Verleihung nach § 6 (lit c, zweiter Fall). -/
  | verliehen
  /-- Keine der Grundlagen. -/
  | keine
  deriving DecidableEq, Repr

/-- § 5 Abs 2: Die Führung des Landeswappens ist verboten, außer in den Fällen des Abs 1. Die Antwort `ja` heißt „verboten“,
    `nein` heißt „nicht verboten“. `fuehrung` ist die Wertung, ob die Handlung eine Führung im Sinn des § 3 Abs 1 ist.
    Eine Grundlage nach Abs 1 nimmt den Fall aus dem Verbot; ohne sie gilt das Verbot.
    Vor dem 1. Mai 2025 `offen` (siehe Kopf).
    @key p5/abs2/satz1
    @nicht-modelliert p5/abs2/satz2: ähnlich geänderte Form, ob eine Form „ähnlich“ ist, ist eine Wertung. -/
def fuehrungVerboten (stichtag : Datum) (fuehrung : Wertung) (b : Befugnis) : Wertung :=
  if inFassung stichtag then und fuehrung (if b = .keine then ja else nein) else offen

/-- § 8 Abs 2: Das nach § 6 verliehene Recht erlischt bei natürlichen Personen mit dem Tod, bei juristischen Personen oder eingetragenen
    Personengesellschaften mit dem Untergang. `eingetreten` ist die Tatsache dieses Endes (Tod oder Untergang).
    Die Personenart bestimmt nur, welches Ende gemeint ist; die Rechtsfolge ist dieselbe.
    @key p8/abs2 -/
def erlischt (stichtag : Datum) (eingetreten : Bool) : Wertung :=
  if inFassung stichtag then (if eingetreten then ja else nein) else offen

/-- Die Tatsachen und Wertungen, an die § 8 Abs 3 den Widerruf knüpft. Alle Felder sind Pflichtfelder ohne Voreinstellung. -/
structure Widerrufslage where
  /-- Natürliche oder juristische Person. -/
  traeger : Traeger
  /-- lit a: die Voraussetzungen, unter denen das Recht erteilt wurde, sind weggefallen (Wertung, nach § 6). -/
  voraussetzungWeggefallen : Wertung
  /-- lit b: eine missbräuchliche Führung ist zu befürchten (Wertung). -/
  missbrauchZuBefuerchten : Wertung
  /-- lit c: die Führung erfolgt abweichend von der verliehenen Berechtigung (Tatsache). -/
  abweichend : Bool
  /-- lit d: Insolvenzverfahren eröffnet, oder Konkursantrag mangels Kostendeckung abgewiesen (Tatsache). -/
  insolvenz : Bool
  /-- lit e: natürliche Person, die vom allgemeinen Wahlrecht zum Kärntner Landtag ausgeschlossen ist (Tatsache). Bei juristischen
      Personen ohne Wirkung. -/
  wahlrechtAusschluss : Bool
  /-- lit f: juristische Person oder eingetragene Personengesellschaft, die ihren Sitz in ein anderes Bundesland oder ins Ausland
      verlegt (Tatsache). Bei natürlichen Personen ohne Wirkung. -/
  sitzverlegung : Bool

/-- Der Tatsachenteil der lit e und f, nur für die Personenart, die er nennt. -/
def wahlrechtOderSitz (l : Widerrufslage) : Bool :=
  match l.traeger with
  | .natuerlich => l.wahlrechtAusschluss
  | .juristisch => l.sitzverlegung

/-- § 8 Abs 3: Erteilte Berechtigungen nach § 6 sind von der Landesregierung zu widerrufen, wenn einer der Gründe lit a bis f vorliegt. Ein festgestellter Grund aus den
    Tatsachen (lit c bis f) ergibt `ja`, unabhängig von den Wertungen. Sonst gilt die Kleene-Verknüpfung der Wertungen lit a und b.
    Ein Widerruf ist Pflicht („sind … zu widerrufen“), kein Ermessen.
    @key p8/abs3 -/
def widerrufPflicht (stichtag : Datum) (l : Widerrufslage) : Wertung :=
  if inFassung stichtag then
    if l.abweichend || l.insolvenz || wahlrechtOderSitz l then ja
    else oder l.voraussetzungWeggefallen l.missbrauchZuBefuerchten
  else offen

/-- § 14 Abs 2: Verwaltungsübertretungen werden mit einer Geldstrafe bis zu 2180 Euro bestraft. `betragCent` ist die verhängte Strafe
    in Cent. `ja`: die Strafe liegt innerhalb der Obergrenze. Eine Untergrenze hat das Gesetz nicht; sie folgt aus dem VStG und ist
    nicht gerechnet.
    @key p14/abs2 -/
def geldstrafeZulaessig (betragCent : Nat) : Wertung :=
  if betragCent ≤ 218000 then ja else nein

/-! ## Beispiele und Sätze -/

/-- Beispiel: Eine Handlung, die Führung ist, ohne Grundlage gibt das Verbot. -/
theorem krntLSG_fuehrung_ohne_grundlage :
    fuehrungVerboten ⟨2026, 12, 31⟩ ja .keine = ja := by decide

/-- Beispiel: Mit einer Verleihung nach § 6 ist die Führung nicht verboten; auch ein offener Führungsbegriff bleibt bei
    `nein`, weil die Grundlage den Fall aus dem Verbot nimmt. Vor 2025 gibt es `offen`. -/
theorem krntLSG_grundlage_nimmt_aus :
    fuehrungVerboten ⟨2026, 12, 31⟩ ja .verliehen = nein ∧
    fuehrungVerboten ⟨2026, 12, 31⟩ offen .verliehen = nein ∧
    fuehrungVerboten ⟨2024, 12, 31⟩ ja .keine = offen := by decide

/-- Beispiel: Ein Erlöschen ist nur das Eintreten des Endes. -/
theorem krntLSG_erlischt_beispiel :
    erlischt ⟨2026, 12, 31⟩ true = ja ∧ erlischt ⟨2026, 12, 31⟩ false = nein := by decide

/-- Satz: Steht eine Tatsache des § 8 Abs 3 fest, ist der Widerruf `ja`, auch wenn die Wertungen offen sind. Beispiel:
    eine juristische Person, die ihren Sitz ins Ausland verlegt, ohne dass die Wertungen entschieden wären. -/
theorem krntLSG_widerruf_tatsache_schlaegt_offen :
    widerrufPflicht ⟨2026, 12, 31⟩
      { traeger := .juristisch, voraussetzungWeggefallen := offen, missbrauchZuBefuerchten := offen,
        abweichend := false, insolvenz := false, wahlrechtAusschluss := false, sitzverlegung := true } = ja := by decide

/-- Satz: Ohne Tatsache und mit beiden Wertungen `nein` ist kein Widerruf zu erfolgen. -/
theorem krntLSG_widerruf_ohne_grund :
    widerrufPflicht ⟨2026, 12, 31⟩
      { traeger := .natuerlich, voraussetzungWeggefallen := nein, missbrauchZuBefuerchten := nein,
        abweichend := false, insolvenz := false, wahlrechtAusschluss := false, sitzverlegung := false } = nein := by decide

/-- Satz: Der Wahlrechtsausschluss wirkt nur bei natürlichen Personen (lit e), die Sitzverlegung nur bei juristischen (lit f). -/
theorem krntLSG_wahlrecht_nur_natuerlich :
    widerrufPflicht ⟨2026, 12, 31⟩
      { traeger := .juristisch, voraussetzungWeggefallen := nein, missbrauchZuBefuerchten := nein,
        abweichend := false, insolvenz := false, wahlrechtAusschluss := true, sitzverlegung := false } = nein ∧
    widerrufPflicht ⟨2026, 12, 31⟩
      { traeger := .natuerlich, voraussetzungWeggefallen := nein, missbrauchZuBefuerchten := nein,
        abweichend := false, insolvenz := false, wahlrechtAusschluss := false, sitzverlegung := true } = nein := by decide

/-- Satz: Die Geldstrafe bis 2180 Euro ist in der Grenze zulässig (218 000 Cent), der nächsthöhere Cent-Betrag nicht. -/
theorem krntLSG_geldstrafe_grenze :
    geldstrafeZulaessig 218000 = ja ∧ geldstrafeZulaessig 218001 = nein := by decide

/-- Der Tatsachenteil der lit e zählt für natürliche Personen (`krntLSG_wahlrecht_nur_natuerlich`). -/
theorem krntLSG_wahlrecht_beispiel : wahlrechtOderSitz
    { traeger := .natuerlich, voraussetzungWeggefallen := nein, missbrauchZuBefuerchten := nein,
      abweichend := false, insolvenz := false, wahlrechtAusschluss := true, sitzverlegung := false } = true := by decide

end AustrianLawLean.KrntLSG.Landessymbole
