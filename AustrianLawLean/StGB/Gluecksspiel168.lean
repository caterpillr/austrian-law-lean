import AustrianLawLean.GSpG.Strafen
import AustrianLawLean.Grundlagen.Wertung

/-!
# Strafgesetzbuch — Glücksspiel zum eigenen Vorteil (§ 168)

Wer ein Glücksspiel oder ein verbotenes Spiel veranstaltet, um daraus Geld zu machen, oder sich gewerbsmäßig daran beteiligt, ist
gerichtlich strafbar. Spielt man bloß für einen guten Zweck oder bloß zum Zeitvertreib um wenig Geld, ist das Veranstalten straflos.
Wann das Glücksspielgesetz vorgeht, rechnet das Modul zum Glücksspielgesetz; dieses Modul ergänzt die Frage nach den geringen
Beträgen und die Beteiligung.

Fassung: RIS, geltende Fassung am 25. Dezember 2026, CC BY 4.0, Strafgesetzbuch (StGB, Gesetzesnummer `10002296`): § 168
(`NOR12029714`) (in Kraft seit 1. Jänner 1975).

Zitate:
* **§ 168 Abs 1 StGB:** „… ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen, es sei denn, daß bloß zu gemeinnützigen Zwecken oder bloß zum Zeitvertreib und um geringe Beträge gespielt wird.“
* **§ 168 Abs 2 StGB:** „Wer sich gewerbsmäßig an einem solchen Spiel beteiligt, ist mit Freiheitsstrafe bis zu sechs Monaten oder mit Geldstrafe bis zu 360 Tagessätzen zu bestrafen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

RIS Justiz, abgefragt am 25. Dezember 2026: ‚StGB § 168‘ 28 Treffer (die ersten zehn gelesen). Nicht abgefragt: VwGH, VfGH.

* **OGH RS0094788** (`ECLI:AT:OGH0002:1982:RS0094788`): »am Einzelspiel orientiert zu lösen, es sei denn, daß der Spielveranstalter vorsätzlich "Serienspiele" veranlaßt oder zu solchen Gelegenheiten bietet.« (`geringeBetraege`; dort für Spielautomaten)
* **OGH RS0094719** (`ECLI:AT:OGH0002:1991:RS0094719`): »Die Frage, ob um geringe Beträge gespielt wird, ist am Einzelspiel orientiert zu lösen«
* **OGH RS0131513** (`ECLI:AT:OGH0002:2016:RS0131513`): »Jedenfalls für privat organisierte Kartenspiele haben die Entscheidungen des EuGH 9. 9. 2010, C‑64/08, Engelmann und EuGH 30. 4. 2014, C‑390/12, Pfleger ua nichts an der Anwendbarkeit des § 168 StGB geändert.« (kein Einfluss auf das Ergebnis)

## Spannungen

Keine Spannung zwischen Wortlaut und den gelesenen Rechtssätzen festgestellt.

**Wortlautfragen:**

* **Gilt die Ausnahme auch für die Beteiligung (Abs 2)?** Abs 2 verweist auf ‚ein solches Spiel‘; ob damit auch die Ausnahme des Abs 1
  für gemeinnützige Zwecke und Zeitvertreib um geringe Beträge mitgemeint ist, sagt der Text nicht. `beteiligung168` gibt dann `offen`.

## Befunde

* **Geringe Beträge: Einzelspiel, außer bei Serienspielen (`geringe_betraege_einzelspiel`).** Bei Serienspielen kommt es auf die
  zusammengerechneten Beträge an.
* **Zeitvertreib allein genügt nicht (`ausnahme_nur_mit_beidem`).** Die Ausnahme braucht Zeitvertreib und geringe Beträge.

## Annahmen

* Ob ein Spiel vom Zufall abhängt, ob jemand gewerbsmäßig handelt und ob Beträge gering sind, ist Eingabe; eine Grenze in Euro nennt
  der Text nicht.

## Nicht modelliert

* Die Folgen des Zusammentreffens mit § 52 des Glücksspielgesetzes (im Modul zu den Strafen nach dem Glücksspielgesetz).
* Die zivilrechtliche Nichtigkeit verbotener Spiele (§§ 879, 1174 ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: § 168 StGB, OGH RS0094788, RS0094719, RS0131513 | `geringe_betraege_einzelspiel`, `ausnahme_nur_mit_beidem`, `beteiligung_beispiele`

namespace AustrianLawLean.StGB.Gluecksspiel168

open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.GSpG.Strafen (Veranstaltung168)

/-- Ob um geringe Beträge gespielt wird: am Einzelspiel gemessen, bei Serienspielen an der Summe (RS0094788, RS0094719). -/
def geringeBetraege (einzelspielGering serienspiele summeGering : Wertung) : Wertung :=
  match serienspiele with
  | .ja => summeGering
  | .nein => einzelspielGering
  | .offen => if einzelspielGering = summeGering then einzelspielGering else .offen

/-- § 168 Abs 1: die Ausnahme bloß gemeinnütziger Zwecke oder bloßen Zeitvertreibs um geringe Beträge.
    @key p168/abs1 -/
def ausnahme (blossGemeinnuetzig blossZeitvertreib geringe : Wertung) : Wertung :=
  Wertung.oder blossGemeinnuetzig (Wertung.und blossZeitvertreib geringe)

/-- § 168 Abs 1 mit der Ausnahme: Ist das Veranstalten oder Fördern strafbar? `v` sagt die Tatbestandsmerkmale; seine beiden
    Ausnahmefelder gelten hier nicht, die Ausnahme kommt aus `ausn`. -/
def veranstaltung (v : Veranstaltung168) (ausn : Wertung) : Wertung :=
  if ({ v with gemeinnuetzig := false, zeitvertreibGeringeBetraege := false } : Veranstaltung168).erfuellt then Wertung.nicht ausn
  else .nein

/-- § 168 Abs 2: gewerbsmäßige Beteiligung an einem Zufalls- oder verbotenen Spiel; greift die Ausnahme des Abs 1, ist offen, ob sie
    auch hier gilt.
    @key p168/abs2 -/
def beteiligung168 (zufallOderVerboten gewerbsmaessig ausn : Wertung) : Wertung :=
  match Wertung.und zufallOderVerboten gewerbsmaessig with
  | .nein => .nein
  | .ja => if ausn = .nein then .ja else .offen
  | .offen => .offen

/-- **Befund (geringe Beträge):** Ohne Serienspiele zählt das Einzelspiel, mit ihnen die Summe. -/
theorem geringe_betraege_einzelspiel :
    geringeBetraege .ja .nein .nein = .ja ∧ geringeBetraege .nein .nein .ja = .nein ∧
    geringeBetraege .ja .ja .nein = .nein ∧ geringeBetraege .nein .ja .ja = .ja ∧
    geringeBetraege .ja .offen .nein = .offen ∧ geringeBetraege .ja .offen .ja = .ja := by
  decide

/-- **Befund (Ausnahme):** Zeitvertreib allein oder geringe Beträge allein genügen nicht. -/
theorem ausnahme_nur_mit_beidem :
    ausnahme .nein .ja .nein = .nein ∧ ausnahme .nein .nein .ja = .nein ∧ ausnahme .nein .ja .ja = .ja ∧
    ausnahme .ja .nein .nein = .ja ∧ ausnahme .nein .ja .offen = .offen := by
  decide

/-- Veranstaltung eines Zufallsspiels mit Vorteilsabsicht. -/
def pokerabend : Veranstaltung168 :=
  { zufallOderVerboten := true, veranstaltetOderFoerdert := true, vermoegensvorteil := true }

/-- **Befund (Veranstalten):** Strafbar ohne Ausnahme, straflos mit ihr; ohne Vorteilsabsicht nicht. -/
theorem veranstaltung_beispiele :
    veranstaltung pokerabend .nein = .ja ∧ veranstaltung pokerabend .ja = .nein ∧
    veranstaltung pokerabend .offen = .offen ∧
    veranstaltung { pokerabend with vermoegensvorteil := false } .nein = .nein ∧
    veranstaltung { pokerabend with gemeinnuetzig := true } .nein = .ja := by
  decide

/-- **Befund (Beteiligung):** Gewerbsmäßig ist die Teilnahme auch ohne Veranstalten strafbar; bei Ausnahmelage offen. -/
theorem beteiligung_beispiele :
    beteiligung168 .ja .ja .nein = .ja ∧ beteiligung168 .ja .nein .nein = .nein ∧ beteiligung168 .nein .ja .nein = .nein ∧
    beteiligung168 .ja .ja .ja = .offen ∧ beteiligung168 .ja .offen .nein = .offen := by
  decide

end AustrianLawLean.StGB.Gluecksspiel168
