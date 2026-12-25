import AustrianLawLean.Grundlagen.DiagrammLinks
import AustrianLawLean.JagdFischerei.Uebersicht

/-!
# Entscheidungsbaum: Darf ich hier fischen?

Kinder gehen einen eigenen Ast; alle anderen fragen der Reihe nach: Erlaubnis, Vorarlberg, Karte, bezahlte Abgabe. Kein Ende sagt ein
uneingeschränktes Ja (`kein_uneingeschraenktes_ja`): Aufsicht, Zustimmung, Schonzeiten und Gewässerregeln stehen nur in der Tabelle der
Übersichtsseite oder in den Landesgesetzen. Zahlen in den Kästen kommen aus den Funktionen der Module.

Fassung: keine eigene Norm; siehe die Landesmodule.

## Rechtsprechung

Siehe die eingebundenen Module.

## Befunde

* **Kein Ende ist ein glattes Ja (`kein_uneingeschraenktes_ja`):** Wer nach dem Bild handelt, muss in jedem Fall noch etwas prüfen oder
  lassen.
* **Kinderalter aus den Modulen (`kinder_alter_spanne`):** Die eigene Karte gibt es je Land ab 10 bis 14 Jahren.

## Nicht modelliert

* Die Ausnahme vom Erlaubnisschein, wenn der Berechtigte selbst dabei ist, steht nur im Kasten; wer unter Aufsicht fischt, braucht je nach
  Land eigene Papiere.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: Entscheidungsbaum zum Fischen als Diagramm | `kein_uneingeschraenktes_ja`, `kinder_alter_spanne`

set_option autoImplicit false

namespace AustrianLawLean.JagdFischerei.DiagrammFischen

open AustrianLawLean.Grundlagen (Bundesland)
open AustrianLawLean.Grundlagen.Diagramm
open AustrianLawLean.Grundlagen.DiagrammLinks (docs hatKante alleKnotenVerlinkt)
open AustrianLawLean.JagdFischerei.Uebersicht (fischKarteAb kindOhneKarte)

/-- Die kleinste und die größte Altersgrenze, ab der es eine eigene Jahreskarte gibt. -/
def karteSpanne : Nat × Nat :=
  let alter := [Bundesland.burgenland, .kaernten, .niederoesterreich, .oberoesterreich, .salzburg, .steiermark, .tirol,
    .vorarlberg, .wien].filterMap fischKarteAb
  (alter.foldl min 99, alter.foldl max 0)

/-- Ab wann man in Vorarlberg eine Erlaubnis bekommen kann. -/
def vorarlbergAb : Nat := 7

/-- Ab wie vielen Tagen Vorarlberg den Fischerausweis verlangt. -/
def vorarlbergOhneAusweisTage : Nat := 14

/-- Die vier Fragen des Baums samt Kinderast. -/
inductive Frage where
  | kind
  | aufsicht
  | erlaubnis
  | vorarlberg
  | karte
  | abgabe
  deriving DecidableEq, Repr

/-- Die Angaben zur Person. -/
structure Angaben where
  /-- Unter 14 Jahren? -/
  kind : Bool
  /-- Ist eine volljährige Person dabei, die dort fischen darf? -/
  aufsicht : Bool
  /-- Erlaubnis dessen, der sie vergeben darf, oder er selbst ist dabei. -/
  erlaubnis : Bool
  /-- Wird in Vorarlberg gefischt? -/
  vorarlberg : Bool
  /-- Fischerkarte dieses Landes. -/
  karte : Bool
  /-- Abgabe des Jahres bezahlt (bei befristeter Karte: Karte noch gültig). -/
  abgabe : Bool

/-- Die Antwort auf eine Frage. -/
def antwort (a : Angaben) : Frage → Bool
  | .kind => a.kind
  | .aufsicht => a.aufsicht
  | .erlaubnis => a.erlaubnis
  | .vorarlberg => a.vorarlberg
  | .karte => a.karte
  | .abgabe => a.abgabe

/-- Die Enden. -/
inductive Ende where
  | kindAllein
  | kindBegleitet
  | keineErlaubnis
  | vorarlberg
  | gast
  | abgabeFehlt
  | unterVorbehalt
  deriving DecidableEq, Repr

/-- Der Baum: ein Ende oder eine Frage mit zwei Teilbäumen. -/
inductive Baum where
  | blatt (e : Ende)
  | frage (f : Frage) (ja nein : Baum)

/-- Den Fragen folgen. -/
def auswerten (a : Angaben) : Baum → Ende
  | .blatt e => e
  | .frage f j n => if antwort a f then auswerten a j else auswerten a n

/-- Der Baum zum Fischen. -/
def baum : Baum :=
  .frage .kind (.frage .aufsicht (.blatt .kindBegleitet) (.blatt .kindAllein))
    (.frage .erlaubnis
      (.frage .vorarlberg (.blatt .vorarlberg)
        (.frage .karte (.frage .abgabe (.blatt .unterVorbehalt) (.blatt .abgabeFehlt)) (.blatt .gast)))
      (.blatt .keineErlaubnis))

/-- **Satz (Erlaubnis zuerst):** Wer kein Kind ist und keine Erlaubnis hat, endet immer bei „nicht fischen“. -/
theorem ohne_erlaubnis_nicht (a : Angaben) (hk : a.kind = false) (he : a.erlaubnis = false) : auswerten a baum = .keineErlaubnis := by
  simp [auswerten, baum, antwort, hk, he]

/-- **Satz (Abgabe):** Mit Erlaubnis und Karte, aber ohne bezahlte Abgabe, endet man beim Zahlen. -/
theorem ohne_abgabe (a : Angaben) (hk : a.kind = false) (he : a.erlaubnis = true) (hv : a.vorarlberg = false)
    (hc : a.karte = true) (hb : a.abgabe = false) : auswerten a baum = .abgabeFehlt := by
  simp [auswerten, baum, antwort, hk, he, hv, hc, hb]

/-- Kennung des Knotens eines Endes. -/
def endeKennung : Ende → String
  | .kindAllein => "kindAllein"
  | .kindBegleitet => "kindBegleitet"
  | .keineErlaubnis => "keineErlaubnis"
  | .vorarlberg => "vbgEnde"
  | .gast => "gast"
  | .abgabeFehlt => "abgabeFehlt"
  | .unterVorbehalt => "vorbehalt"

/-- Kennung eines Teilbaums. -/
def Baum.kennung : Baum → String
  | .blatt e => endeKennung e
  | .frage .kind _ _ => "kind"
  | .frage .aufsicht _ _ => "aufsicht"
  | .frage .erlaubnis _ _ => "erlaubnis"
  | .frage .vorarlberg _ _ => "vbg"
  | .frage .karte _ _ => "karte"
  | .frage .abgabe _ _ => "abgabe"

/-- Alle Teilbäume. -/
def Baum.teilbaeume : Baum → List Baum
  | .blatt e => [.blatt e]
  | .frage f j n => .frage f j n :: (j.teilbaeume ++ n.teilbaeume)

/-- Ein Knoten mit Link auf eine Deklaration. -/
def knoten (id beschriftung : String) (art : Knotenart) (decl : Lean.Name) : Knoten :=
  { id, beschriftung, art, url := docs `AustrianLawLean.JagdFischerei.Uebersicht decl, ris := "" }

/-- Die Kästen. -/
def kaesten : List Knoten :=
  [ knoten "kind" "Sind Sie unter 14?" .anfang `AustrianLawLean.JagdFischerei.Uebersicht.kindOhneKarte,
    knoten "aufsicht" "Ist eine volljährige Person\ndabei, die dort\nfischen darf?" .zwischen
      `AustrianLawLean.JagdFischerei.Uebersicht.kindOhneKarte,
    knoten "kindBegleitet" ("Meist möglich, je Land mit\nErlaubnis, eigenen Papieren\noder Zustimmung: Tabelle.\nVorarlberg: unter " ++
        toString vorarlbergAb ++ " nie.") .offen `AustrianLawLean.JagdFischerei.Uebersicht.kindOhneKarte,
    knoten "kindAllein" ("Nicht ohne Weiteres:\nEigene Karte je Land ab\n" ++ toString karteSpanne.1 ++ " bis " ++
        toString karteSpanne.2 ++ " Jahren. Tabelle.") .verletzt `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "erlaubnis" "Haben Sie die Erlaubnis\ndessen, der dort Erlaubnisse\nvergeben darf (oft Pächter),\noder ist er dabei?" .zwischen
      `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "keineErlaubnis" "Nicht fischen.\nErst die Erlaubnis holen." .verletzt
      `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "vbg" "Fischen Sie in\nVorarlberg?" .zwischen `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "vbgEnde" ("Keine Landeskarte nötig.\nLänger als " ++ toString (vorarlbergOhneAusweisTage / 7) ++
        " Wochen:\nFischerausweis. Erlaubnis\nmitnehmen.") .offen `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "karte" "Haben Sie eine Fischerkarte\ndieses Landes?" .zwischen
      `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "gast" "Ohne Karte nicht fischen.\nGast- oder Jahreskarte\nholen: Tabelle." .verletzt
      `AustrianLawLean.JagdFischerei.Uebersicht.fischGastTage,
    knoten "abgabe" "Ist die Karte heuer gültig\n(Abgabe bezahlt, befristete\nKarte nicht abgelaufen)?" .zwischen
      `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "abgabeFehlt" "Nicht fischen, bis die\nAbgabe bezahlt ist." .verletzt
      `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb,
    knoten "vorbehalt" "Karte, Erlaubnis und\nZahlungsbeleg mitnehmen.\nSchonzeiten und Regeln des\nGewässers beachten." .offen
      `AustrianLawLean.JagdFischerei.Uebersicht.fischKarteAb ]

/-- Das Bild. -/
def diagramm : Diagramm where
  titel := "Darf ich hier fischen?"
  richtung := .obenUnten
  knoten := kaesten
  kanten :=
    [ { von := "kind", nach := "aufsicht", beschriftung := "ja" },
      { von := "kind", nach := "erlaubnis", beschriftung := "nein", verlauf := .hauptweg },
      { von := "aufsicht", nach := "kindBegleitet", beschriftung := "ja" },
      { von := "aufsicht", nach := "kindAllein", beschriftung := "nein" },
      { von := "erlaubnis", nach := "vbg", beschriftung := "ja", verlauf := .hauptweg },
      { von := "erlaubnis", nach := "keineErlaubnis", beschriftung := "nein" },
      { von := "vbg", nach := "vbgEnde", beschriftung := "ja" },
      { von := "vbg", nach := "karte", beschriftung := "nein", verlauf := .hauptweg },
      { von := "karte", nach := "abgabe", beschriftung := "ja", verlauf := .hauptweg },
      { von := "karte", nach := "gast", beschriftung := "nein" },
      { von := "abgabe", nach := "vorbehalt", beschriftung := "ja", verlauf := .hauptweg },
      { von := "abgabe", nach := "abgabeFehlt", beschriftung := "nein" } ]

/-- **Satz (Bild und Baum):** Zu jeder Frage führt für ‚ja‘ und ‚nein‘ ein Pfeil zum Teilbaum, mit dem der Prüfer weiterrechnet, und
    die beiden Beschriftungen stimmen. -/
theorem antworten_haben_pfeile :
    (baum.teilbaeume.all fun t => match t with
      | .blatt _ => true
      | .frage _ j n => (diagramm.kanten.any fun k => k.von == t.kennung && k.nach == j.kennung && k.beschriftung == "ja") &&
          (diagramm.kanten.any fun k => k.von == t.kennung && k.nach == n.kennung && k.beschriftung == "nein")) = true := by
  decide +kernel

/-- **Satz (kein glattes Ja):** Keines der Enden hat die Art ‚erfüllt‘. -/
theorem kein_uneingeschraenktes_ja : (kaesten.all fun k => k.art != .erfuellt) = true := by
  decide +kernel

/-- **Satz (Kinderalter):** Die eigene Karte gibt es je nach Land ab 10 bis 14 Jahren. -/
theorem kinder_alter_spanne : karteSpanne = (10, 14) := by
  decide +kernel

/-- **Satz (Vorarlberg):** Unter `vorarlbergAb` keine Erlaubnis; länger als `vorarlbergOhneAusweisTage` nur mit Ausweis. -/
theorem vorarlberg_grenzen :
    VbgFischG.erlaubnisAbs2Erfuellt (vorarlbergAb - 1) 1 true true = false ∧
      VbgFischG.erlaubnisAbs2Erfuellt vorarlbergAb vorarlbergOhneAusweisTage false false = true ∧
      VbgFischG.erlaubnisAbs2Erfuellt vorarlbergAb (vorarlbergOhneAusweisTage + 1) false false = false ∧
      fischKarteAb .vorarlberg = none := by
  decide +kernel

/-- **Jeder Kasten ist verlinkt, das Bild ist wohlgeformt.** -/
theorem verlinkt_und_wohlgeformt : alleKnotenVerlinkt diagramm = true ∧ diagramm.Wohlgeformt := by
  constructor <;> decide +kernel

/-- **Alle Pfeile des Bildes.** -/
theorem pfeile : diagramm.kanten.map (fun k => (k.von, k.nach, k.beschriftung)) =
    [ ("kind", "aufsicht", "ja"), ("kind", "erlaubnis", "nein"), ("aufsicht", "kindBegleitet", "ja"),
      ("aufsicht", "kindAllein", "nein"), ("erlaubnis", "vbg", "ja"), ("erlaubnis", "keineErlaubnis", "nein"),
      ("vbg", "vbgEnde", "ja"), ("vbg", "karte", "nein"), ("karte", "abgabe", "ja"), ("karte", "gast", "nein"),
      ("abgabe", "vorbehalt", "ja"), ("abgabe", "abgabeFehlt", "nein") ] := by
  decide +kernel

/-- **Satz (Kästen mit Zahlen):** So lauten die Texte, in die Zahlen aus den Modulen eingesetzt sind. -/
theorem kaesten_mit_zahlen :
    (kaesten.filter fun k => ["kindBegleitet", "kindAllein", "vbgEnde"].contains k.id).map (·.beschriftung) =
      [ "Meist möglich, je Land mit\nErlaubnis, eigenen Papieren\noder Zustimmung: Tabelle.\nVorarlberg: unter 7 nie.",
        "Nicht ohne Weiteres:\nEigene Karte je Land ab\n10 bis 14 Jahren. Tabelle.",
        "Keine Landeskarte nötig.\nLänger als 2 Wochen:\nFischerausweis. Erlaubnis\nmitnehmen." ] := by
  decide +kernel

end AustrianLawLean.JagdFischerei.DiagrammFischen
