import AustrianLawLean.ASVG.Mutterschaft157
import AustrianLawLean.BKUVG.Angehoerige
import AustrianLawLean.BKUVG.KvBehandlung

/-!
# B-KUVG: Leistungen aus dem Versicherungsfall der Mutterschaft (§§ 73, 74, 76 bis 78)

Fassung: Gesetzesnummer `10008215`. RIS, geltende Fassung am 1. Jänner 2027, CC BY 4.0. Beamten-Kranken- und Unfallversicherungsgesetz (B-KUVG):
§ 73 (`NOR12095553`), § 74 (`NOR40262642`), § 76 (`NOR40264451`), § 77 (`NOR12095557`), § 78 (`NOR12095558`).

Dazu ergänzend gelesen: § 289 Abs 3 (NOR40262645) zum Inkrafttreten des § 74 Abs 4.

Zitate:
* **§ 73:** „Der Versicherungsfall der Mutterschaft umfaßt die Schwangerschaft, die Entbindung und die sich daraus ergebenden Folgen, soweit diese Folgen nicht als Versicherungsfall der Krankheit anzusehen sind.“
* **§ 74 Abs 2:** „wenn die Entbindung vor dem Ablauf des 302. Tages nach der Auflösung der Ehe stattfindet.“
* **§ 74 Abs 4:** „Hebammenbeistand nach § 76 ist über die Bestimmungen des § 73 hinaus zu gewähren, wenn eine Fehlgeburt nach Vollendung der 18. Schwangerschaftswoche eintritt.“
* **§ 78:** „Für die Entbindung ist Pflege in einer Krankenanstalt zu gewähren; die Bestimmungen der §§ 59, 67 und 68 sind hiebei entsprechend anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt beim OGH und VwGH zu § 74: ohne Treffer. Zu §§ 73, 76 bis 78 nicht abgefragt.

## Spannungen

**Reine Wortlautfragen**
* § 78 nennt keine Höchstdauer der Pflege zur Entbindung; § 161 Abs 1 ASVG begrenzt sie auf zehn Tage. Das Modell fügt keine Grenze hinzu.

## Befunde

* **Pflege zur Entbindung ohne Zehn-Tage-Grenze** (`bkuvg_entbindungspflege_ohne_grenze`), anders als im ASVG.

## Annahmen

* Die Krankheitsfolge einer Entbindung ist eine Eingabe (§ 73 verweist auf den Versicherungsfall der Krankheit).
* § 74 Abs 2 nennt die Ehegattin; für eingetragene Partnerinnen ist die Frage offen (wie `ASVG.Mutterschaft157.nachAufloesung`).
* Für Fehlgeburten vor dem 1. September 2024 ist die Vorfassung nicht gelesen (offen).

## Nicht modelliert

* @nicht-modelliert 10008215/p77/abs2: Behelfe zur Mutter- und Säuglingspflege ‚können‘ beigestellt werden; Ermessen ohne Anspruch und ohne rechenbare Folge.

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 73, 74, 76 bis 78 B-KUVG (Mutterschaft: Umfang, Anspruch, Beistand, Pflege) | `bkuvg_entbindungspflege_ohne_grenze`, `bkuvg_mutterschaft_anspruch`

set_option autoImplicit false

namespace AustrianLawLean.BKUVG.KvMutterschaft

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung
open AustrianLawLean.Grundlagen.Wertung.Wertung

/-- § 73: Gehört eine Folge zum Versicherungsfall der Mutterschaft? Schwangerschaft, Entbindung und ihre Folgen, soweit sie nicht Krankheit sind.
    @key 10008215/p73/t1 -/
def zurMutterschaft (ausSchwangerschaftOderEntbindung krankheit : Bool) : Bool :=
  ASVG.Mutterschaft157.folgeZaehltZurMutterschaft ausSchwangerschaftOderEntbindung krankheit

/-- § 74 Abs 1: Anspruch haben die Versicherten und die weiblichen Angehörigen, die die Voraussetzungen des § 56 erfüllen (`angehoerig`: der Sachverhalt nach § 56, falls die Person nur Angehörige sein kann).
    `nein` für männliche Angehörige; sonst `offen`, wenn Abs 1 keinen Anspruch gibt (Abs 2 und die Nachwirkung des § 55 können ihn geben).
    @key 10008215/p74/abs1 -/
def anspruchMutterschaft (versichert weiblich : Bool) (angehoerig : Option Angehoerige.Sachverhalt) : Wertung :=
  if versichert then ja
  else match angehoerig with
    | some s =>
      if !weiblich then nein
      else if Angehoerige.anspruch s == .angehoeriger then ja else offen
    | none => offen

/-- § 74 Abs 2: Der Ehegattin bleiben die Leistungen auch nach Auflösung der Ehe (Tod, Aufhebung, Scheidung, Nichtigerklärung), wenn die Entbindung vor dem Ablauf des 302. Tages stattfindet.
    @key 10008215/p74/abs2 -/
def nachEheAufloesung (eingetragenePartnerin : Bool) (aufloesung entbindung : Datum) : Wertung :=
  ASVG.Mutterschaft157.nachAufloesung eingetragenePartnerin aufloesung entbindung

/-- § 74 Abs 3 Satz 1 und 3: Bei mehrfach begründetem Anspruch nach Abs 2 werden die Leistungen nur einmal gewährt; bei Geldleistungen die höhere. `ansprueche`: die Beträge je begründetem Anspruch (Cent).
    @key 10008215/p74/abs3/satz1
    @key 10008215/p74/abs3/satz3 -/
def einmaligeGeldleistung (ansprueche : List Nat) : Nat := ansprueche.foldl max 0

/-- § 74 Abs 3 Satz 2: Leistungspflichtig ist der Versicherungsträger, der zuerst in Anspruch genommen wird (`inAnspruch` in der Reihenfolge der Inanspruchnahme).
    @key 10008215/p74/abs3/satz2 -/
def leistungspflichtig {α : Type} (inAnspruch : List α) : Option α := inAnspruch.head?

/-- § 74 Abs 4 (seit 1. September 2024, § 289 Abs 3): Hebammenbeistand auch bei einer Fehlgeburt nach Vollendung der 18. Schwangerschaftswoche; vor diesem Tag offen.
    @key 10008215/p74/abs4 -/
def hebammeBeiFehlgeburt (vollendeteWochen : Nat) (inanspruchnahme : Datum) : Wertung :=
  if inanspruchnahme.lt ⟨2024, 9, 1⟩ then offen else ASVG.Mutterschaft157.hebammeBeiFehlgeburt vollendeteWochen

/-- Die Personen des § 76 Satz 1. -/
inductive Beistand where
  | arzt
  | hebamme
  /-- Gehobener Dienst für Gesundheits- und Krankenpflege mit Spezialisierung in Kinder- und Jugendlichenpflege. -/
  | kinderkrankenpflege
  /-- Andere Personen. -/
  | andere
  deriving DecidableEq, Repr

/-- § 76 Satz 1: Ärztlicher Beistand, Hebammenbeistand und Beistand durch Angehörige der Kinder- und Jugendlichenpflege werden in entsprechender Anwendung der §§ 55 und 63 Abs 1 bis 3 gewährt; andere nennt der
    Satz nicht.
    @key 10008215/p76/t1/satz1 -/
def beistand : Beistand → Wertung
  | .arzt | .hebamme | .kinderkrankenpflege => ja
  | .andere => offen

/-- § 76 Satz 2: Wer nicht die Vertragspartner oder eigenen Einrichtungen in Anspruch genommen hat, erhält Kostenersatz nach § 59.
    @key 10008215/p76/t1/satz2 -/
def beistandKostenersatz (vertragspartnerOderEigene : Bool) : Bool := ASVG.Mutterschaft157.kostenersatzBeistand vertragspartnerOderEigene false

/-- § 78: Für die Entbindung ist Pflege in einer Krankenanstalt zu gewähren, ohne Höchstdauer; die §§ 59, 67 und 68 gelten entsprechend. Für anderes sagt § 78 nichts.
    @key 10008215/p78/t1 -/
def entbindungspflege (zurEntbindung : Bool) : Wertung := if zurEntbindung then ja else offen

private def ehe (eigenerSchutz : Bool) : Angehoerige.Sachverhalt :=
  { verhaeltnis := .ehegatte, eigenerKrankenschutz := eigenerSchutz, ausbildungImAusland := false, abs9Ausschluss := .nein, auslandsErwerbAbs10 := .nein }

/-- Anspruch nach § 74 Abs 1: Versicherte immer; eine angehörige Ehefrau mit Aufenthalt im Inland ohne eigenen Schutz; ein männlicher Angehöriger nicht. -/
theorem bkuvg_mutterschaft_anspruch :
    anspruchMutterschaft true false none = ja ∧ anspruchMutterschaft false true (some (ehe false)) = ja ∧
    anspruchMutterschaft false false (some (ehe false)) = nein ∧
    anspruchMutterschaft false true (some (ehe true)) = offen ∧
    anspruchMutterschaft false true none = offen := by
  decide

/-- Nachbarwerte: 302. Tag nach der Auflösung (1. Jänner 2027) ist der 30. Oktober 2027; 18 vollendete Wochen am 1. September 2024 geben Beistand, 17 oder der Tag davor nicht sicher. -/
theorem bkuvg_mutterschaft_grenzen :
    nachEheAufloesung false ⟨2027, 1, 1⟩ ⟨2027, 10, 30⟩ = ja ∧ nachEheAufloesung false ⟨2027, 1, 1⟩ ⟨2027, 10, 31⟩ = nein ∧
    nachEheAufloesung true ⟨2027, 1, 1⟩ ⟨2027, 5, 1⟩ = offen ∧
    hebammeBeiFehlgeburt 18 ⟨2024, 9, 1⟩ = ja ∧ hebammeBeiFehlgeburt 17 ⟨2024, 9, 1⟩ = offen ∧ hebammeBeiFehlgeburt 18 ⟨2024, 8, 31⟩ = offen := by
  decide +kernel

theorem bkuvg_mutterschaft_leistungen :
    zurMutterschaft true false = true ∧ zurMutterschaft true true = false ∧ zurMutterschaft false false = false ∧
    einmaligeGeldleistung [4000, 7000] = 7000 ∧ einmaligeGeldleistung [7000, 4000] = 7000 ∧ einmaligeGeldleistung [] = 0 ∧
    leistungspflichtig ["BVAEB", "ÖGK"] = some "BVAEB" ∧ leistungspflichtig ["ÖGK", "BVAEB"] = some "ÖGK" ∧
    beistand .hebamme = ja ∧ beistand .andere = offen ∧ beistandKostenersatz false = true ∧ beistandKostenersatz true = false := by
  decide

/-- Die Pflege zur Entbindung hat keine Tageshöchstzahl; das ASVG trennt am zehnten Tag (`ASVG.Mutterschaft157.entbindungsTage`). -/
theorem bkuvg_entbindungspflege_ohne_grenze :
    entbindungspflege true = ja ∧ entbindungspflege false = offen ∧ ASVG.Mutterschaft157.entbindungsTage 14 = (10, 4) := by
  decide

end AustrianLawLean.BKUVG.KvMutterschaft
