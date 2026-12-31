import AustrianLawLean.DevG.Inlaender
import AustrianLawLean.Grundlagen.Fristende

/-!
# Meldungen an die Oesterreichische Nationalbank (Meldeverordnung ZABIL 1/2022)

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, geltende Fassung am 31. Dezember 2026. Meldeverordnung ZABIL 1/2022 der OeNB (BGBl. II Nr. 573/2020), Gesetzesnummer
`20011407`, § 3 (`NOR40228901`), § 4 (`NOR40228902`), § 9 (`NOR40228907`), § 10 (`NOR40228908`), § 15 (`NOR40228913`), § 16 (`NOR40228914`), § 19 (`NOR40228917`),
§ 20 (`NOR40228918`), § 21 (`NOR40228919`), § 32 (`NOR40228930`), § 33 (`NOR40228931`). Die Verordnung ist auf § 6 DevG 2004 gestützt
und seit 1. Jänner 2022 in Kraft (§ 35). Verstöße: Geldstrafe bis 5 000 Euro (§ 5 der Verordnung mit § 10 DevG, `NOR40138899`).

## Geltungsbeginn

Die Termine für Zeiträume vor dem 1. Jänner 2022 und die Funktion `meldetermin` dafür geben `none`.

## Lesarten

* **Termin auf einem freien Tag (§ 3 Abs 9):** Samstag, Sonntag, gesetzlicher Feiertag schieben auf den nächsten Werktag; Karfreitag und
  24. Dezember nennt die Verordnung nicht.
* **Meldegrenzen:** „erreichen oder überschreiten“, also einschließlich der Grenze.

## Nicht modelliert

* Direktinvestitionen und Wertpapiere, die über § 8 und § 31 hinaus Meldeinhalte verlangen, Finanzderivate und die Anlagen (Schaubilder).
* Ausnahme für internationale Organisationen und Vorrechtsinhaber (§ 4 Z 2): als Eingabe nicht geführt.

## Nicht modellierte Stellen

@nicht-modelliert 20011407/p3/abs1: Technische Übermittlungsstandards.
@nicht-modelliert 20011407/p3/abs2: Sprache der Meldung (Deutsch).
@nicht-modelliert 20011407/p3/abs3: Registrierung und Authentisierung.
@nicht-modelliert 20011407/p3/abs4: Gliederung der Meldeinhalte.
@nicht-modelliert 20011407/p3/abs5: alle Meldeinhalte einer Periode in einer Meldung.
@nicht-modelliert 20011407/p3/abs6: Stammdaten.
@nicht-modelliert 20011407/p3/abs7: Umrechnungskurse.
@nicht-modelliert 20011407/p3/abs8: Länder- und Währungscodes.
@nicht-modelliert 20011407/p3/abs10: Berichtigungen „unverzüglich“, ohne Termin.
@nicht-modelliert 20011407/p3/abs11: Aufbewahrung der Unterlagen, Auskunftsrecht der OeNB.
@nicht-modelliert 20011407/p19/abs4: Meldepflicht bei Rechten an natürlichen Ressourcen.
-/

-- Modultabelle: Meldungen an die OeNB nach der ZABIL 1/2022 | `zabil_grenzen`

set_option autoImplicit false

namespace AustrianLawLean.DevG.Meldepflicht

open AustrianLawLean.Grundlagen (Datum)

/-- § 3 Abs 9: Der Termin `tag` rückt von Samstag, Sonntag oder Feiertag auf den nächsten Werktag.
    @key 20011407/p3/abs9 -/
def aufWerktag (tag : Datum) : Datum :=
  Datum.ofTag (AustrianLawLean.Grundlagen.Fristende.Regel.art5.verschiebe
    (AustrianLawLean.Grundlagen.Fristende.argKalender .offen) false tag.toTag)

/-- Der 15. des Monats nach (`jahr`, `monat`). -/
def fuenfzehnterDanach (jahr monat : Nat) : Datum :=
  if monat ≥ 12 then ⟨jahr + 1, 1, 15⟩ else ⟨jahr, monat + 1, 15⟩

/-- §§ 10, 16, 21 und 33: Letzter Tag für die Meldung. `monat` ist der Monat des wirtschaftlichen Übergangs (bei Sonstigen
    Investitionen der Monat, bei Wertpapieren der letzte Monat des Quartals). `none` vor 2022 und bei unmöglichem Monat.
    @key 20011407/p10
    @key 20011407/p16
    @key 20011407/p21
    @key 20011407/p33 -/
def meldetermin (jahr monat : Nat) : Option Datum :=
  if jahr < 2022 ∨ monat = 0 ∨ 12 < monat then none else some (aufWerktag (fuenfzehnterDanach jahr monat))

/-- § 3 Abs 12: Wen trifft die Meldepflicht bei einem Treuhandverhältnis? Beauftragt ein Inländer einen Treuhänder, den Treugeber
(Inländer); beauftragt ein Ausländer einen inländischen Treuhänder, den Treuhänder.
@key 20011407/p3/abs12 -/
def treuhaenderMeldet (treugeberInlaender : Bool) : Bool := !treugeberInlaender

/-- § 3 Abs 13: Unselbständige inländische Einheiten von Ausländern (Zweigniederlassungen) sind wie Inländer meldepflichtig.
@key 20011407/p3/abs13 -/
def zaehltAlsInlaender (inlaender unselbstaendigeEinheitVonAuslaender : Bool) : Bool := inlaender || unselbstaendigeEinheitVonAuslaender

/-- § 10 DevG 2004: Höchststrafe in Euro bei Verstoß gegen die Meldepflicht.
@key 20003062/p10 -/
def hoechststrafeEuro : Nat := 5000

/-- § 4 Z 1: Befreit sind österreichische Bedienstete einer Gebietskörperschaft mit Dienstort im Ausland samt Familie im Haushalt.
    @key 20011407/p4 -/
def befreit (bedienstetMitDienstortImAusland oesterreicher : Bool) : Bool := bedienstetMitDienstortImAusland && oesterreicher

/-- § 19 Abs 1 bis 3 und § 20: Meldepflichtig ist der Inländer bei einem Geschäft mit einem Ausländer oder dem Ausland
    (`mitAusland`); ein Kauf zwischen zwei Inländern ist es nicht, auch wenn die Liegenschaft im Ausland liegt. Wickelt ein
    inländischer Notar eine Erbschaft an Ausländer oder den Verkauf einer inländischen Liegenschaft zwischen zwei Ausländern ab,
    meldet er; das rechnet die Funktion nicht. Grenze 100 000 Euro (in Cent) je Geschäftsfall; bei Miete und Pacht
    die Summe der Meldeperiode. Schenkungen und Erbschaften von Liegenschaften zählen mit dem Verkehrswert (§ 18 Abs 3).
    @key 20011407/p19/abs1
    @key 20011407/p19/abs2
    @key 20011407/p19/abs3
    @key 20011407/p20 -/
def liegenschaftMeldepflichtig (inlaender mitAusland : Bool) (betragCent : Nat) : Bool :=
  inlaender && mitAusland && decide (10000000 ≤ betragCent)

/-- § 9: Direktinvestitionen ab 500 000 Euro je Geschäftsfall; eine Auflösung oder vollständige Veräußerung immer.
    @key 20011407/p9 -/
def direktinvestitionMeldepflichtig (inlaender aufloesung : Bool) (betragCent : Nat) : Bool :=
  inlaender && (aufloesung || decide (50000000 ≤ betragCent))

/-- § 15 Abs 1 und 2: Sonstige Investitionen (oder Handelskredite) mit Bestand ab 10 Millionen Euro, Forderungen und
    Verpflichtungen je für sich. `frueherUeberschritten`: Die Grenze wurde schon überschritten und seither nicht in sechs
    aufeinanderfolgenden Monaten unterschritten (Abs 3).
    @key 20011407/p15/abs1
    @key 20011407/p15/abs2
    @key 20011407/p15/abs3 -/
def sonstigeMeldepflichtig (inlaender frueherUeberschritten : Bool) (forderungenCent verpflichtungenCent : Nat) : Bool :=
  inlaender && (frueherUeberschritten || decide (1000000000 ≤ forderungenCent) || decide (1000000000 ≤ verpflichtungenCent))

/-- § 32: Wertpapiere, die nicht auf einem inländischen Depot liegen, ab 5 Millionen Euro Summe.
    @key 20011407/p32 -/
def wertpapiereMeldepflichtig (inlaender : Bool) (summeCent : Nat) : Bool := inlaender && decide (500000000 ≤ summeCent)

/-- **Satz (Grenzen):** Genau an der Grenze ist zu melden, einen Cent darunter nicht; die Auflösung einer Direktinvestition
immer. -/
theorem zabil_grenzen :
    liegenschaftMeldepflichtig true true 10000000 = true ∧ liegenschaftMeldepflichtig true true 9999999 = false ∧
      liegenschaftMeldepflichtig true false 10000000 = false ∧
      liegenschaftMeldepflichtig false true 10000000 = false ∧ direktinvestitionMeldepflichtig true false 50000000 = true ∧
      direktinvestitionMeldepflichtig true false 49999999 = false ∧ direktinvestitionMeldepflichtig true true 0 = true ∧
      direktinvestitionMeldepflichtig false true 0 = false ∧ sonstigeMeldepflichtig true false 1000000000 0 = true ∧
      sonstigeMeldepflichtig true false 999999999 999999999 = false ∧ sonstigeMeldepflichtig true false 0 1000000000 = true ∧
      sonstigeMeldepflichtig true true 0 0 = true ∧ sonstigeMeldepflichtig false true 0 0 = false ∧
      wertpapiereMeldepflichtig true 500000000 = true ∧ wertpapiereMeldepflichtig true 499999999 = false ∧
      wertpapiereMeldepflichtig false 500000000 = false ∧ befreit true true = true ∧ befreit true false = false ∧
      befreit false true = false ∧ treuhaenderMeldet true = false ∧ treuhaenderMeldet false = true ∧
      zaehltAlsInlaender false true = true ∧ zaehltAlsInlaender false false = false ∧ zaehltAlsInlaender true false = true ∧
      hoechststrafeEuro = 5000 := by
  decide

/-- **Satz (Termine):** Für März 2027 ist der 15. April 2027; fällt der 15. auf Wochenende oder Feiertag, der nächste Werktag
(Mai 2027: der 15. ist ein Samstag, Pfingstmontag 17. Mai, also 18. Mai). -/
theorem zabil_termine :
    meldetermin 2027 3 = some ⟨2027, 4, 15⟩ ∧ meldetermin 2027 4 = some ⟨2027, 5, 18⟩ ∧
      meldetermin 2027 12 = some ⟨2028, 1, 17⟩ ∧ meldetermin 2021 12 = none ∧ meldetermin 2027 0 = none ∧
      meldetermin 2027 13 = none := by
  decide +kernel

/-- **Satz (Ränder):** Ab 2022 gibt es einen Termin; der 15. Dezember (November-Meldung) und der 15. Jänner (Dezember 2026) stehen
    selbst. Der Karfreitag (15. April 2022) ist hier kein Feiertag nach § 3 Abs 9 und bleibt Termin; das ist eine Lesart. -/
theorem zabil_termine_raender :
    meldetermin 2022 1 = some ⟨2022, 2, 15⟩ ∧ meldetermin 2027 11 = some ⟨2027, 12, 15⟩ ∧
      meldetermin 2026 12 = some ⟨2027, 1, 15⟩ ∧ meldetermin 2022 3 = some ⟨2022, 4, 15⟩ := by
  decide +kernel

end AustrianLawLean.DevG.Meldepflicht
