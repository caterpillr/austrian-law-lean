import AustrianLawLean.Jugendschutz
import AustrianLawLean.Jugendschutz.Ausgehzeiten
import AustrianLawLean.Jugendschutz.Allaussagen
import AustrianLawLean.SJG.Aufenthalt
import AustrianLawLean.TJG.Aufenthalt
import AustrianLawLean.VbgKJG.Uebertretung
import AustrianLawLean.WrJSchG.Verbote

/-!
# Jugendschutz im Überblick: die Tabellen der Übersichtsseite

Die Seite `jugendschutz.html` stellt die neun Jugendschutzgesetze nebeneinander. Dieses Modul rechnet nichts neu: Jede
Zelle ist hier an die Funktion des Landesmoduls gebunden. Die Quellen mit Wortlaut und RIS-Nummer stehen in den
Landesmodulen (`Jugendschutz`, `BgldJSchG`, `KJSG`, `NOeJG`, `OoeJSchG`, `SJG`, `StJG`, `TJG`, `VbgKJG`, `WrJSchG`;
für die Ausgehzeiten § 8 BgldJSchG, § 8 K-JSG, § 15 NÖ JG, § 5 Oö. JSchG, § 24 S.JG, § 15 StJG, § 13 TJG,
§ 12 Vbg. KJG, § 8 WrJSchG; für Alkohol und Tabak § 11 BgldJSchG, § 12 K-JSG, § 18 NÖ JG, § 8 Oö. JSchG, § 36 S.JG,
§ 18 StJG, §§ 18 bis 18b TJG, § 16 Vbg. KJG, § 11 WrJSchG; Nächtigung § 26 S.JG und § 16 TJG; Straffreiheit
§ 40 S.JG, § 21 Vbg. KJG).

## Lesart

Uhrzeit, ab der die Zeiten wieder laufen, ist 5 Uhr. Die Eingaben (triftiger, wichtiger oder rechtfertigender Grund,
Art der Veranstaltung) sind Wertungen, die dieses Modul nicht entscheidet.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Jugendschutz aller neun Länder im Überblick (Übersichtsseite) | `ausgehzeit_tabelle`, `begleitung_betraute`, `beutel_tabelle`

namespace AustrianLawLean.Jugendschutz.Uebersicht

open Grundlagen Jugendschutz

/-- Das Ende der Ausgehzeit allein für unter 12, 12 und 13, 14 und 15 Jahre (`Uhrzeit.um 0 0` ist Mitternacht). -/
def ausgehEnde : Bundesland → Uhrzeit × Uhrzeit × Uhrzeit
  | .salzburg => (Uhrzeit.um 21 0, Uhrzeit.um 23 0, Uhrzeit.um 1 0)
  | .oberoesterreich => (Uhrzeit.um 22 0, Uhrzeit.um 22 0, Uhrzeit.um 0 0)
  | _ => (Uhrzeit.um 23 0, Uhrzeit.um 23 0, Uhrzeit.um 1 0)

/-- **Tabelle Ausgehzeiten:** Die Uhrzeiten der Seite sind genau die erlaubten Zeiten der neun Landesmodule, ab 16 gibt
    es keine. -/
theorem ausgehzeit_tabelle (land : Bundesland) (alter : Nat) (t : Uhrzeit) :
    Jugendschutz.erlaubteZeit land alter t =
      if alter < 12 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (ausgehEnde land).1 t
      else if alter < 14 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (ausgehEnde land).2.1 t
      else if alter < 16 then Uhrzeit.zwischen (Uhrzeit.um 5 0) (ausgehEnde land).2.2 t
      else true := by
  cases land <;> by_cases h12 : alter < 12 <;> by_cases h14 : alter < 14 <;>
    simp [Jugendschutz.erlaubteZeit, ausgehEnde, BgldJSchG.erlaubteZeit, KJSG.erlaubteZeit, NOeJG.erlaubteZeit,
      OoeJSchG.erlaubteZeit, SJG.erlaubteZeit, StJG.erlaubteZeit, TJG.erlaubteZeit, VbgKJG.erlaubteZeit,
      WrJSchG.erlaubteZeit, h12, h14] <;> omega

/-- Zählt diese Person im Land als Begleitung? (Die Begriffe heißen Aufsichtsperson oder Begleitperson.) -/
def begleitungZaehlt (land : Bundesland) (b : Begleitung) : Bool :=
  match land with
  | .burgenland => BgldJSchG.istBegleitperson b
  | .kaernten => KJSG.istAufsichtsperson b
  | .niederoesterreich => NOeJG.istBegleitperson b
  | .oberoesterreich => OoeJSchG.istAufsichtsperson b
  | .salzburg => SJG.istAufsichtsperson b
  | .steiermark => StJG.istAufsichtsperson b
  | .tirol => TJG.istAufsichtsperson b
  | .vorarlberg => VbgKJG.istAufsichtsperson b
  | .wien => WrJSchG.istBegleitperson b

/-- Eltern (Erziehungsberechtigte) zählen überall. -/
theorem begleitung_eltern (land : Bundesland) (alter : Nat) :
    begleitungZaehlt land ⟨alter, true, false, false⟩ = true := by
  cases land <;> rfl

/-- **Betraute Personen zählen in allen neun Ländern genau ab 18** (Ausnahme Kärnten für Minderjährige nach § 4 Abs 2
    K-JSG, nicht Teil dieser Funktion). -/
theorem begleitung_betraute (land : Bundesland) (alter : Nat) :
    begleitungZaehlt land ⟨alter, false, true, false⟩ = decide (18 ≤ alter) := by
  cases land <;> simp [begleitungZaehlt, BgldJSchG.istBegleitperson, KJSG.istAufsichtsperson,
    NOeJG.istBegleitperson, OoeJSchG.istAufsichtsperson, SJG.istAufsichtsperson, StJG.istAufsichtsperson,
    TJG.istAufsichtsperson, VbgKJG.istAufsichtsperson, WrJSchG.istBegleitperson]

/-- Ab welchem Alter zählt die Leitung einer Jugendorganisation ohne eigene Betrauung? `none`: nicht eigens genannt. -/
def jugendleitungAb : Bundesland → Option Nat
  | .burgenland | .wien => some 0
  | .niederoesterreich | .tirol => some 18
  | .vorarlberg => some 16
  | .kaernten | .oberoesterreich | .salzburg | .steiermark => none

theorem begleitung_jugendleitung (land : Bundesland) (alter : Nat) :
    begleitungZaehlt land ⟨alter, false, false, true⟩ =
      match jugendleitungAb land with
      | some n => decide (n ≤ alter)
      | none => false := by
  cases land <;> simp [begleitungZaehlt, jugendleitungAb, BgldJSchG.istBegleitperson, KJSG.istAufsichtsperson,
    NOeJG.istBegleitperson, OoeJSchG.istAufsichtsperson, SJG.istAufsichtsperson, StJG.istAufsichtsperson,
    TJG.istAufsichtsperson, VbgKJG.istAufsichtsperson, WrJSchG.istBegleitperson]

/-- Alleinsein auf der Straße mit dem Grund des Landes (triftig, wichtig, rechtfertigend, Heimweg) um 2 Uhr, mit 15:
    Er hilft überall außer in Oberösterreich und der Steiermark. -/
theorem grund_tabelle (land : Bundesland) :
    aufenthaltErlaubt land
      { alter := 15, ort := Ort.strasse, zeit := Uhrzeit.um 2 0, begleitung := none,
        rechtfertigenderGrund := true, behoerdlichBeschraenkt := false } = some true ↔
      (land ≠ .oberoesterreich ∧ land ≠ .steiermark) :=
  grund_beispiel_gdw land

/-- Gasthaus: Salzburg (§ 25 S.JG) und Tirol (§ 16 TJG) regeln es eigens, sonst gilt, was an allgemein zugänglichen
    Orten gilt. `begleitet`: mit den Eltern. -/
def gasthaus (land : Bundesland) (alter : Nat) (t : Uhrzeit) (begleitet grund : Bool) : Option Bool :=
  match land with
  | .salzburg => some (SJG.gasthausErlaubt alter t begleitet)
  | .tirol => some (TJG.gasthausErlaubt alter t begleitet grund)
  | _ => aufenthaltErlaubt land
      { alter := alter, ort := Ort.strasse, zeit := t,
        begleitung := if begleitet then some ⟨40, true, false, false⟩ else none,
        rechtfertigenderGrund := grund, behoerdlichBeschraenkt := false }

/-- Außer in Salzburg und Tirol: allein und ohne Grund im Gasthaus genau zu den Ausgehzeiten. -/
theorem gasthaus_wie_strasse (land : Bundesland) (hs : land ≠ .salzburg) (ht : land ≠ .tirol) (alter : Nat)
    (t : Uhrzeit) : gasthaus land alter t false false = some (Jugendschutz.erlaubteZeit land alter t) := by
  cases land <;> simp_all [gasthaus, aufenthaltErlaubt, Jugendschutz.erlaubteZeit, Ort.strasse,
    BgldJSchG.aufenthaltErlaubt, KJSG.aufenthaltErlaubt, NOeJG.aufenthaltErlaubt, OoeJSchG.aufenthaltErlaubt,
    StJG.aufenthaltErlaubt, VbgKJG.aufenthaltErlaubt, WrJSchG.aufenthaltErlaubt, WrJSchG.begleitet]

/-- Salzburg: Im Gasthaus hilft kein Grund (auch nicht der Heimweg). -/
theorem gasthaus_salzburg (alter : Nat) (h : alter < 16) (t : Uhrzeit) (grund : Bool) :
    gasthaus .salzburg alter t false grund = some (Jugendschutz.erlaubteZeit .salzburg alter t) := by
  have h16 : ¬ 16 ≤ alter := by omega
  simp [gasthaus, SJG.gasthausErlaubt, Jugendschutz.erlaubteZeit, h16]

/-- Tirol: Kinder allein und ohne wichtigen Grund gar nicht, 14- und 15-Jährige bis 1 Uhr. -/
theorem gasthaus_tirol (t : Uhrzeit) (alter : Nat) :
    (alter < 14 → gasthaus .tirol alter t false false = some false) ∧
    (14 ≤ alter → alter < 16 →
      gasthaus .tirol alter t false false = some (Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t)) := by
  constructor
  · intro h
    have h16 : ¬ 16 ≤ alter := by omega
    simp [gasthaus, TJG.gasthausErlaubt, h16, h]
  · intro h14 h16
    have h1 : ¬ 16 ≤ alter := by omega
    have h2 : ¬ alter < 14 := by omega
    simp [gasthaus, TJG.gasthausErlaubt, h1, h2]

/-- Gasthaus um 23:30 Uhr mit 13: Die Eltern öffnen es (außer in Salzburg und Tirol bereits als Ausgehzeit), in Tirol auch
    ein wichtiger Grund. -/
theorem gasthaus_begleitet (land : Bundesland) :
    gasthaus land 13 (Uhrzeit.um 23 30) true false = some true ∧
    gasthaus .tirol 13 (Uhrzeit.um 12 0) false true = some true ∧
    gasthaus .tirol 14 (Uhrzeit.um 2 0) false true = some false := by
  cases land <;> decide

/-- Ein Aufenthalt allein auf einer öffentlichen Veranstaltung, ohne Grund und ohne Bescheid. -/
def alleinVeranstaltung (alter : Nat) (t : Uhrzeit) : Aufenthalt :=
  ⟨alter, Ort.veranstaltung, t, none, false, false⟩

/-- Burgenland, Kärnten, Niederösterreich, Oberösterreich, Steiermark, Wien: Bei Veranstaltungen gelten die
    Ausgehzeiten. -/
theorem veranstaltung_wie_strasse (land : Bundesland) (hs : land ≠ .salzburg) (ht : land ≠ .tirol)
    (hv : land ≠ .vorarlberg) (alter : Nat) (t : Uhrzeit) :
    aufenthaltErlaubt land (alleinVeranstaltung alter t) = some (Jugendschutz.erlaubteZeit land alter t) := by
  cases land <;> simp_all [alleinVeranstaltung, aufenthaltErlaubt, Jugendschutz.erlaubteZeit, Ort.veranstaltung,
    BgldJSchG.aufenthaltErlaubt, KJSG.aufenthaltErlaubt, NOeJG.aufenthaltErlaubt, OoeJSchG.aufenthaltErlaubt,
    StJG.aufenthaltErlaubt, WrJSchG.aufenthaltErlaubt, WrJSchG.begleitet]

/-- Vorarlberg nennt für Veranstaltungen keine Uhrzeit (§ 15 Vbg. KJG: der Veranstalter schließt aus). -/
theorem veranstaltung_vorarlberg (alter : Nat) (t : Uhrzeit) :
    aufenthaltErlaubt .vorarlberg (alleinVeranstaltung alter t) = some true := by
  simp [alleinVeranstaltung, aufenthaltErlaubt, VbgKJG.aufenthaltErlaubt, Ort.veranstaltung]

/-- Salzburg: allein zu den Ausgehzeiten; danach kommt es auf die Art der Veranstaltung an. -/
theorem veranstaltung_salzburg (alter : Nat) (h6 : 6 < alter) (h16 : alter < 16) (t : Uhrzeit) :
    aufenthaltErlaubt .salzburg (alleinVeranstaltung alter t) =
      if Jugendschutz.erlaubteZeit .salzburg alter t then some true else none := by
  have h1 : ¬ 16 ≤ alter := by omega
  have h2 : ¬ alter ≤ 6 := by omega
  simp [alleinVeranstaltung, aufenthaltErlaubt, SJG.aufenthaltErlaubtW, SJG.aufenthaltErlaubt,
    SJG.veranstaltungErlaubt, Jugendschutz.erlaubteZeit, Ort.veranstaltung, h1, h2]
  try rfl

/-- Tirol: Kinder bis 23 Uhr (mit Aufsichtsperson bis 24 Uhr), 14- und 15-Jährige allein bis 1 Uhr; danach kommt es
    auf den Veranstalter an. -/
theorem veranstaltung_tirol (t : Uhrzeit) (alter : Nat) :
    (alter < 14 → aufenthaltErlaubt .tirol (alleinVeranstaltung alter t) =
      some (Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 23 0) t)) ∧
    (alter < 14 → aufenthaltErlaubt .tirol
        { alleinVeranstaltung alter t with begleitung := some ⟨40, true, false, false⟩ } =
      some (Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 0 0) t)) ∧
    (14 ≤ alter → alter < 16 → aufenthaltErlaubt .tirol (alleinVeranstaltung alter t) =
      if Uhrzeit.zwischen (Uhrzeit.um 5 0) (Uhrzeit.um 1 0) t then some true else none) := by
  refine ⟨fun h => ?_, fun h => ?_, fun h14 h16 => ?_⟩
  · have h16 : ¬ 16 ≤ alter := by omega
    simp [alleinVeranstaltung, aufenthaltErlaubt, TJG.aufenthaltErlaubtW, TJG.aufenthaltErlaubt,
      TJG.veranstaltungErlaubt, Ort.veranstaltung, h16, h]
  · have h16 : ¬ 16 ≤ alter := by omega
    simp [alleinVeranstaltung, aufenthaltErlaubt, TJG.aufenthaltErlaubtW, TJG.aufenthaltErlaubt,
      TJG.veranstaltungErlaubt, TJG.istAufsichtsperson, Ort.veranstaltung, h16, h]
  · have h1 : ¬ 16 ≤ alter := by omega
    have h2 : ¬ alter < 14 := by omega
    simp [alleinVeranstaltung, aufenthaltErlaubt, TJG.aufenthaltErlaubtW, TJG.aufenthaltErlaubt,
      TJG.veranstaltungErlaubt, Ort.veranstaltung, h1, h2]

/-- **Tabelle Alkohol und Tabak:** allgemein zugänglich, ohne Promille- und Rauschgrenzen: Bier und Wein ab 16,
    Schnaps, Tabak und E-Zigarette ab 18, beim Konsum wie beim Verkauf, in allen neun Ländern. -/
theorem alkohol_tabak_tabelle (land : Bundesland) (alter : Nat) :
    (darf land alter .bierWein .konsumieren Ort.strasse = some true ↔ 16 ≤ alter) ∧
    (darf land alter .spirituose .konsumieren Ort.strasse = some true ↔ 18 ≤ alter) ∧
    (darf land alter .nikotin .konsumieren Ort.strasse = some true ↔ 18 ≤ alter) ∧
    (darfAbgeben land alter .bierWein Ort.strasse = some true ↔ 16 ≤ alter) ∧
    (darfAbgeben land alter .spirituose Ort.strasse = some true ↔ 18 ≤ alter) ∧
    (darfAbgeben land alter .nikotin Ort.strasse = some true ↔ 18 ≤ alter) :=
  ⟨(strasse_erlaubt_gdw land alter .konsumieren).1, (strasse_erlaubt_gdw land alter .konsumieren).2.1,
    (strasse_erlaubt_gdw land alter .konsumieren).2.2, (strasse_abgabe_gdw land alter).1,
    (strasse_abgabe_gdw land alter).2.1, (strasse_abgabe_gdw land alter).2.2⟩

/-- Die Nikotinbeutel-Regel des Landesmoduls. -/
def beutel (land : Bundesland) (alter : Nat) : Wertung.Wertung :=
  match land with
  | .burgenland => BgldJSchG.nikotinbeutelVerboten alter
  | .kaernten => KJSG.nikotinbeutelVerboten alter
  | .niederoesterreich => NOeJG.nikotinbeutelVerboten alter
  | .oberoesterreich => OoeJSchG.nikotinbeutelVerboten alter
  | .salzburg => SJG.nikotinbeutelVerboten alter
  | .steiermark => StJG.nikotinbeutelVerboten alter
  | .tirol => TJG.nikotinbeutelVerboten alter
  | .vorarlberg => VbgKJG.nikotinbeutelVerboten alter
  | .wien => WrJSchG.nikotinbeutelVerboten alter

/-- **Tabelle Nikotinbeutel:** unter 18 ausdrücklich verboten in Oberösterreich, Salzburg, Steiermark, Tirol und Wien;
    in Burgenland, Kärnten, Niederösterreich und Vorarlberg offen. -/
theorem beutel_tabelle (land : Bundesland) (alter : Nat) (h : alter < 18) :
    beutel land alter =
      match land with
      | .burgenland | .kaernten | .niederoesterreich | .vorarlberg => .offen
      | _ => .ja := by
  cases land <;> simp [beutel, h, BgldJSchG.nikotinbeutelVerboten, BgldJSchG.jung, KJSG.nikotinbeutelVerboten,
    KJSG.jung, NOeJG.nikotinbeutelVerboten, NOeJG.jung, OoeJSchG.nikotinbeutelVerboten, OoeJSchG.jung,
    SJG.nikotinbeutelVerboten, SJG.jung, StJG.nikotinbeutelVerboten, StJG.jung, TJG.nikotinbeutelVerboten,
    TJG.jung, VbgKJG.nikotinbeutelVerboten, VbgKJG.jung, WrJSchG.nikotinbeutelVerboten, WrJSchG.jung]

/-- Zu Hause (Bier mit 15, Schnaps und Tabak mit 17): nur Burgenland, Niederösterreich und Wien verbieten nichts. -/
theorem zu_hause_tabelle (land : Bundesland) :
    darf land 15 .bierWein .konsumieren Ort.privat = some (istOstregion land) ∧
    darf land 17 .spirituose .konsumieren Ort.privat = some (istOstregion land) ∧
    darf land 17 .nikotin .konsumieren Ort.privat = some (istOstregion land) :=
  ⟨(privat_ostregion_vs_rest land).1, (privat_ostregion_vs_rest land).2.2.1, (privat_ostregion_vs_rest land).2.2.2⟩

/-- Nächtigung ohne Begleitung mit 13: in Salzburg und Tirol verboten (in Tirol außer mit Anlass und Zustimmung der
    Eltern); mit 16 in beiden frei. -/
theorem naechtigung_tabelle :
    SJG.naechtigungVerboten 13 false .offen = .ja ∧ TJG.naechtigungVerboten 13 false false false = true ∧
    TJG.naechtigungVerboten 13 false true true = false ∧
    SJG.naechtigungVerboten 16 false .offen = .nein ∧ TJG.naechtigungVerboten 16 false false false = false := by
  decide

end AustrianLawLean.Jugendschutz.Uebersicht
