import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Wertung

/-!
# Oberösterreichisches Kulturförderungsgesetz (OoeKulturFG): Kunst am Bau, Architektenwettbewerb, Amtszeit, Ablehnung

Keine Rechtsauskunft. Siehe README.

Fassung: RIS, Landesrecht Oberösterreich, Oö. Kulturförderungsgesetz, Gesetzesnummer `10000246`, Abruf vom 31. Dezember 2026
(Gesamtfassung, Stand 1. Januar 2027). Modelliert sind:
* § 4a Abs 1 bis 4 (`LOO40000590`, seit 2000-07-26): Kunst am Bau, Architektenwettbewerb, Anwendung auf Rechtsträger und Gemeinden;
* § 9 Abs 2 (`LOO40011329`, seit 2011-08-05): Funktionsperiode und einmalige Wiederbestellung des Landeskulturbeirates;
* § 5 Abs 7 und 8 (`LOO40011325`, seit 2011-08-05): Nichtanfechtbarkeit der Ablehnung einer finanziellen Förderung.

Vor dem Stichtag der jeweiligen Fassung sagt das Modul nichts (`none` bzw. `offen`). Die früheren Fassungen (§ 9 vor 2011, § 5 vor 2011) sind
nicht gelesen und nicht verglichen. Beträge stehen in Cent. Der Euro-Betrag in § 4a Abs 2 steht in dieser Fassung (Stand der
RIS-Fassung); ob er seit 2000 unverändert ist, ist nicht geprüft.

Zitate (Wortlaut der Fassung oben):
* § 4a Abs 1 Satz 4: „Die dafür vorgesehenen Aufwendungen haben jeweils innerhalb eines Zeitraums von fünf Jahren mindestens 1,5% der
  Bausumme aller Hochbauten, die vom Land in diesem Zeitraum errichtet wurden, zu betragen.“
* § 4a Abs 2 Satz 1: „Bei Hochbauvorhaben des Landes mit einem geschätzten Bauaufwand von über 5,5 Millionen Euro ist ein
  Architektenwettbewerb durchzuführen, sofern es sich nicht um reine Zweckbauten, die für die Öffentlichkeit nicht zugänglich sind,
  handelt.“ Satz 3: „Die Landesregierung kann in besonders zu begründenden Einzelfällen von der Durchführung eines
  Architektenwettbewerbs absehen.“
* § 4a Abs 4: „Abs. 1 bis 3 sind auch für Bauvorhaben von Rechtsträgern, an denen das Land zu mindestens 50% beteiligt ist, sinngemäß
  anzuwenden. Bei Bauvorhaben von Gemeinden und Gemeindeverbänden sind Abs. 1 bis 3 sinngemäß anzuwenden, wenn für das Bauvorhaben
  Landesbeiträge und Bedarfszuweisungen im Ausmaß von insgesamt mehr als 50% der Bausumme gewährt werden.“
* § 9 Abs 2: „Aus den eingelangten Vorschlägen und Bewerbungen bestellt zunächst die Landesregierung die Mitglieder und
  Ersatzmitglieder des Landeskulturbeirates für eine Funktionsperiode von vier Jahren. Die Wiederbestellung eines Mitgliedes
  (Ersatzmitgliedes) für die unmittelbar folgende Funktionsperiode ist nur einmal zulässig.“
* § 5 Abs 7 Satz 2: „Die Ablehnung einer Förderung ist nicht anfechtbar.“ Abs 8: „Die Förderungen gemäß § 4 Z 1 bis 10 gelten nicht als
  finanzielle Förderungen im Sinne dieser Bestimmung.“

Lesarten (der Wortlaut entscheidet sie nicht; ein Beispiel zeigt sie):
* **Zeitraum:** § 4a Abs 1 sagt „jeweils innerhalb eines Zeitraums von fünf Jahren“, ohne festen oder gleitenden Zeitraum. Das Modell
  rechnet für einen Zeitraum, den der Aufrufer wählt (Eingabe der Bausummen dieses Zeitraums).
* **Bauaufwand und Bausumme:** Abs 2 spricht vom „geschätzten Bauaufwand“, Abs 1 und 4 von der „Bausumme“. Das Modell nimmt beide als
  gleich, weil das Gesetz sie nicht trennt.
* **Absehen:** „Die Landesregierung kann … absehen“ ist eine Befugnis. Das Modell nimmt ihre Entscheidung als Eingabe; Ja heißt Absehen
  und damit keine Pflicht, Nein heißt Pflicht, offen heißt offen.
* **Ablehnung:** § 5 gilt nur für die finanzielle Förderung nach § 4 Z 11 (Abs 1 und Abs 8). Für die Arten Z 1 bis 10 sagt das Gesetz
  über die Anfechtung nichts; das Modell gibt dort `offen`.

## Geltungsbeginn

`gilt_ab_kunst` (§ 4a, seit 2000-07-26; der Eurobetrag von Abs 2 erst ab `gilt_ab_euro`, 2002-01-01), `gilt_ab_amt` (§ 9, seit 2011-08-05) und `gilt_ab_ablehnung` (§ 5, seit 2011-08-05).
Vor dem Stichtag gibt die Funktion `none` bzw. `offen`.

## Nicht modelliert

* § 1 bis § 3 (Ziele, Bereiche, Grundsätze der Förderung; § 3 Abs 3 „kein Rechtsanspruch“ ist ein Hinweis ohne Rechnung): Zwecke.
* § 4a Abs 1 Satz 1 und 2 (integrierte künstlerische Gestaltung anstreben, frühzeitig einbeziehen), § 4a Abs 3 (Tiefbauten, Umraumgestaltung):
  Soll-Vorschriften ohne Zahl.
* § 4 (Arten der Förderung), § 5 Abs 1 bis 6 (schriftliches Ansuchen, Finanzierungsplan, Bedingungen, Rückerstattung): Verfahren und
  Bedingungen; die Rückerstattung ist eine Rechtsfolge, aber ohne Frist und Betrag in diesem Modell.
* § 6 (Förderbericht, Bericht an den Landtag alle fünf Jahre): Berichtspflichten ohne Rechnung.
* § 7 Abs 1 bis 5 (Landeskulturbeirat, Fachbeiräte, Zusammensetzung: neun und mindestens neun, höchstens 18 weitere Mitglieder,
  Drittel der Kulturschaffenden): Organisation; § 7 Abs 6 (Sitzungsentschädigung durch Verordnung): ohne Betrag.
* § 8 (Aufgaben des Beirates), § 10 (Organisation, Wahlen, Beiratsausschuss), § 11 (Geschäftsgang: Einberufung binnen zwei Wochen,
  Beschlussfähigkeit bei der Hälfte, Zweidrittelmehrheit für die Geschäftsordnung): nicht modelliert, rechenbar.
* § 9 Abs 1, 3 und 4 (Ausschreibung, Zustimmung und Kundmachung der Bestellung, Nachbesetzung bis zum Ende der Periode): Verfahren.
* § 12 (Inkrafttreten 1. Januar 1988): der Stichtag der älteren Fassungen; vor dem Stichtag der jeweiligen Fassung gibt das Modell
  `none`/`offen`.

## Rechtsprechung

* Abfragen am 1. Januar 2027 (`judikatur`, Gerichte Vwgh, Vfgh, Lvwg, Justiz): Normen ‚KulturFG Oö‘ und der Titel ‚Kulturförderungsgesetz‘, ‚Kunst am Bau‘, ‚Landeskulturbeirat‘ und ‚Kulturbeirat‘ (Normfeld): kein Treffer. Begriffe ‚Kunst am Bau‘ und ‚nicht anfechtbar‘ im Entscheidungstext (`--entscheidungstexte`): kein Treffer bei Lvwg, Vwgh und Vfgh; bei Justiz warnt das Werkzeug wie oben. Daraus folgt: hier ist keine Entscheidung gefunden. § 4a, § 9 Abs 2 und § 5 Abs 7 sind auf den Wortlaut gestützt.

## Befunde

* Die Kunst am Bau ist bei Landesvorhaben ein Mindestbetrag von 1,5 % der Bausumme im gewählten Zeitraum von fünf Jahren
  (`kunstAnteilErreicht`; Beispiel 2 Mio Euro Bausumme: 30.000 Euro).
  Die Summe zählt, nicht ein einzelnes Vorhaben; unterschreitet die Summe den Satz, nennt das Gesetz keine Folge.
* Der Architektenwettbewerb ist über 5,5 Millionen Euro Pflicht, aber nicht bei reinen nicht öffentlichen Zweckbauten; die
  Landesregierung kann im besonders begründeten Einzelfall absehen (`wettbewerbPflicht`; genau 5,5 Millionen Euro sind nicht „über“).
* Für Gemeinden greift § 4a nur, wenn Landesbeiträge und Bedarfszuweisungen mehr als die Hälfte der Bausumme ausmachen; genau die
  Hälfte reicht nicht (`abs4Anwendbar`).
* Ein Mitglied des Landeskulturbeirates kann nur für eine Funktionsperiode unmittelbar wiederbestellt werden; nach einer Pause beschränkt
  § 9 Abs 2 die neuerliche Bestellung nicht (`wiederbestellungZulaessig`).
* Eine Ablehnung einer Geldförderung nach § 4 Z 11 ist nach dem Gesetz nicht anfechtbar (`ablehnungImGesetzAnfechtbar`); ob die
  Verfassung dennoch einen Rechtsbehelf gibt, ist nicht geprüft.
-/

namespace AustrianLawLean.OoeKulturFG

open AustrianLawLean.Grundlagen

/-- Stichtag § 4a (Fassung seit 2000-07-26, LGBl. Nr. 58/2000). -/
def gilt_ab_kunst : Datum := ⟨2000, 7, 26⟩

/-- Ab diesem Tag ist der Euro-Betrag von § 4a Abs 2 anwendbar (Euro-Bargeld; die Fassung von 2000/2001 ist nicht geprüft). -/
def gilt_ab_euro : Datum := ⟨2002, 1, 1⟩

/-- Stichtag § 9 (Fassung seit 2011-08-05, LGBl. Nr. 69/2011). -/
def gilt_ab_amt : Datum := ⟨2011, 8, 5⟩

/-- Stichtag § 5 Abs 7 und 8 (Fassung seit 2011-08-05). -/
def gilt_ab_ablehnung : Datum := ⟨2011, 8, 5⟩

/-- Träger eines Bauvorhabens (§ 4a Abs 1, 2 und 4). -/
inductive Traeger where
  /-- Das Land selbst (§ 4a Abs 1 und 2). -/
  | land
  /-- Rechtsträger, an dem das Land zu `landesanteilProzent` Prozent beteiligt ist (§ 4a Abs 4 Satz 1). -/
  | rechtstraeger (landesanteilProzent : Nat)
  /-- Gemeinde oder Gemeindeverband mit Landesbeiträgen und Bedarfszuweisungen in Cent (§ 4a Abs 4 Satz 2). -/
  | gemeinde (landesbeitraegeCent : Nat)
  /-- Alle anderen Träger: § 4a gilt nicht. -/
  | sonstige

/-- § 4a Abs 4: Gilt Abs 1 bis 3 für das Bauvorhaben? Rechtsträger ab 50 % Landesbeteiligung (mindestens), Gemeinden nur, wenn die
    Landesbeiträge mehr als die Hälfte der Bausumme (in Cent) ausmachen. Ein Landesvorhaben gilt immer.
    @key p4a/abs4 -/
def abs4Anwendbar (t : Traeger) (bausummeCent : Nat) : Bool :=
  match t with
  | .land => true
  | .rechtstraeger p => decide (50 ≤ p)
  | .gemeinde lb => decide (bausummeCent < 2 * lb)
  | .sonstige => false

/-- Ein Hochbauvorhaben für § 4a Abs 2. `bauaufwandCent` ist der geschätzte Bauaufwand in Cent (Lesart: wie die Bausumme).
    `zweckbauOhneOeffentlichkeit`: reiner Zweckbau, der für die Öffentlichkeit nicht zugänglich ist.
    `absehen`: die Landesregierung sieht im besonders begründeten Einzelfall vom Wettbewerb ab. -/
structure Hochbau where
  /-- Träger des Bauvorhabens. -/
  traeger : Traeger
  /-- Geschätzter Bauaufwand in Cent. -/
  bauaufwandCent : Nat
  /-- Reiner Zweckbau, der für die Öffentlichkeit nicht zugänglich ist. -/
  zweckbauOhneOeffentlichkeit : Bool
  /-- Entscheidung der Landesregierung, im Einzelfall vom Wettbewerb abzusehen. -/
  absehen : Wertung.Wertung

/-- § 4a Abs 2 und Abs 4: Architektenwettbewerb. `ja`: Pflicht (Bauaufwand über 5,5 Millionen Euro, das sind 550.000.000 Cent,
    kein reiner nicht öffentlicher Zweckbau, Träger erfasst). `nein`: keine Pflicht, oder die Landesregierung hat im Einzelfall
    abgesehen. `offen`: die Entscheidung über das Absehen ist offen. Vor dem 1. Jänner 2002 `offen` (Eurobetrag).
    @key p4a/abs2
    @key p4a/abs4
    @nicht-modelliert p4a/abs3: Tiefbauten: ästhetische Gestaltung, Soll-Vorschrift ohne Zahl -/
def wettbewerbPflicht (h : Hochbau) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab_euro then .offen
  else if !abs4Anwendbar h.traeger h.bauaufwandCent then .nein
  else if h.zweckbauOhneOeffentlichkeit then .nein
  else if decide (550000000 < h.bauaufwandCent) then Wertung.Wertung.nicht h.absehen
  else .nein

/-- § 4a Abs 1 Satz 4: Die Aufwendungen für die künstlerische Gestaltung betragen in dem gewählten Zeitraum mindestens 1,5 % der
    Bausumme aller Hochbauten des Landes in diesem Zeitraum. Exakt in ganzen Cent: `3 * Summe ≤ 200 * Aufwand`; es gibt kein
    Rundungsgebot, daher keine Rundung. Die Bausummen sind die Eingabe für genau diesen Zeitraum (Lesart: fester oder gleitender
    Zeitraum ist nicht festgelegt). `none` vor dem Stichtag.
    @key p4a/abs1 -/
def kunstAnteilErreicht (aufwendungenCent : Nat) (bausummenCent : List Nat) (stichtag : Datum) : Option Bool :=
  if Datum.lt stichtag gilt_ab_kunst then none
  else some (decide (3 * bausummenCent.sum ≤ 200 * aufwendungenCent))

/-- § 9 Abs 2: Wiederbestellung für die unmittelbar folgende Funktionsperiode nur einmal. `perioden` ist die Zahl der unmittelbar
    aufeinanderfolgenden Funktionsperioden bis jetzt (nach einer Pause 0): Die Beschränkung trifft nach dem Wortlaut nur den Anschluss
    ohne Pause. `none` vor dem Stichtag 2011-08-05.
    @key p9/abs2
    @nicht-modelliert p9/abs1: Ausschreibung und Einladung: Verfahren
    @nicht-modelliert p9/abs3: Zustimmung und Kundmachung der Bestellung: Verfahren
    @nicht-modelliert p9/abs4: Nachbesetzung bis zum Ende der Periode: Verfahren -/
def wiederbestellungZulaessig (stichtag : Datum) (perioden : Nat) : Option Bool :=
  if Datum.lt stichtag gilt_ab_amt then none
  else some (decide (perioden < 2))

/-- Arten der Förderung nach § 4 (für § 5 Abs 1 und 8 entscheidend). -/
inductive Foerderart where
  /-- Finanzielle Förderung nach § 4 Z 11 (Darlehen oder nicht rückzahlbare Zuschüsse). -/
  | z11
  /-- Andere Förderungen nach § 4 Z 1 bis 10 (§ 5 Abs 8: keine finanzielle Förderung im Sinne des § 5). -/
  | andere

/-- § 5 Abs 7 Satz 2 mit Abs 1 und Abs 8: „Die Ablehnung einer Förderung ist nicht anfechtbar.“ `nein` für die finanzielle Förderung
    nach § 4 Z 11: das Gesetz sieht keine Anfechtung vor. Für die übrigen Arten (§ 5 Abs 8) sagt das Gesetz dazu nichts: `offen`.
    Vor dem Stichtag `offen`.
    @key p5/abs7
    @key p5/abs8
    @nicht-modelliert p5/abs1: Schriftliches Ansuchen: Verfahren
    @nicht-modelliert p5/abs2: Finanzierungsplan: Verfahren
    @nicht-modelliert p5/abs3: Höchstausmaß der Förderung und Eigenleistung: Wertung ohne Zahl
    @nicht-modelliert p5/abs4: Leistungsfähigkeit und Mitfinanzierung: Wertung
    @nicht-modelliert p5/abs5: Bindung an Zweckbindung, Verwendungsnachweis und Rückerstattung: ohne Frist in diesem Modell
    @nicht-modelliert p5/abs6: Weitere Bedingungen: Wertung -/
def ablehnungImGesetzAnfechtbar (art : Foerderart) (stichtag : Datum) : Wertung.Wertung :=
  if Datum.lt stichtag gilt_ab_ablehnung then .offen
  else match art with
    | .z11 => .nein
    | .andere => .offen

/-! ## Beispiele und Sätze -/

/-- Beispiel: ein Landesgebäude mit 2.000.000 Euro Bauaufwand (200.000.000 Cent), öffentlich zugänglich, keine Absehen-Entscheidung. -/
def beispielHochbau : Hochbau :=
  { traeger := .land, bauaufwandCent := 200000000, zweckbauOhneOeffentlichkeit := false, absehen := .nein }

example : wettbewerbPflicht beispielHochbau ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000000 } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000001 } ⟨2026, 12, 30⟩ = .ja := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000001, absehen := .ja } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000001, absehen := .offen } ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000001, zweckbauOhneOeffentlichkeit := true } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000001, traeger := .sonstige } ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000001 } ⟨2001, 12, 31⟩ = .offen := by decide +kernel
example : wettbewerbPflicht { beispielHochbau with bauaufwandCent := 550000001 } ⟨2002, 1, 1⟩ = .ja := by decide +kernel

example : abs4Anwendbar (.rechtstraeger 50) 0 = true := by decide +kernel
example : abs4Anwendbar (.rechtstraeger 49) 0 = false := by decide +kernel
example : abs4Anwendbar (.gemeinde 100) 200 = false := by decide +kernel
example : abs4Anwendbar (.gemeinde 101) 200 = true := by decide +kernel
example : abs4Anwendbar .land 0 = true := by decide +kernel

example : kunstAnteilErreicht 3000000 [200000000] ⟨2026, 12, 30⟩ = some true := by decide +kernel
example : kunstAnteilErreicht 2999999 [200000000] ⟨2026, 12, 30⟩ = some false := by decide +kernel
example : kunstAnteilErreicht 3000000 [100000000, 100000000] ⟨2026, 12, 30⟩ = some true := by decide +kernel
example : kunstAnteilErreicht 0 [] ⟨2026, 12, 30⟩ = some true := by decide +kernel
example : kunstAnteilErreicht 3000000 [200000000] ⟨2000, 7, 25⟩ = none := by decide +kernel

example : wiederbestellungZulaessig ⟨2026, 12, 30⟩ 0 = some true := by decide +kernel
example : wiederbestellungZulaessig ⟨2026, 12, 30⟩ 1 = some true := by decide +kernel
example : wiederbestellungZulaessig ⟨2026, 12, 30⟩ 2 = some false := by decide +kernel
example : wiederbestellungZulaessig ⟨2011, 8, 4⟩ 1 = none := by decide +kernel

example : ablehnungImGesetzAnfechtbar .z11 ⟨2026, 12, 30⟩ = .nein := by decide +kernel
example : ablehnungImGesetzAnfechtbar .andere ⟨2026, 12, 30⟩ = .offen := by decide +kernel
example : ablehnungImGesetzAnfechtbar .z11 ⟨2011, 8, 4⟩ = .offen := by decide +kernel

/-- **Satz (Kein Architektenwettbewerb unter der Schwelle):** Ein Bauaufwand bis 5,5 Millionen Euro und ein Landesvorhaben ohne Ausnahme
    erzeugen keine Pflicht nach Abs 2, sobald der Stichtag erreicht ist. -/
theorem oo_wettbewerb_unter_schwelle (h : Hochbau) (s : Datum) (hs : Datum.lt s gilt_ab_euro = false)
    (hb : h.bauaufwandCent ≤ 550000000) :
    wettbewerbPflicht { h with traeger := .land, zweckbauOhneOeffentlichkeit := false } s = .nein := by
  unfold wettbewerbPflicht
  have hb' : ¬ (550000000 < h.bauaufwandCent) := by omega
  simp [hs, abs4Anwendbar, hb']

/-- **Satz (Vor dem Stichtag der Amtszeit gilt nichts):** Liegt der Tag vor dem 5. August 2011, gibt § 9 Abs 2 kein Ergebnis. -/
theorem oo_amtszeit_vor_stichtag (s : Datum) (p : Nat) (h : Datum.lt s gilt_ab_amt = true) :
    wiederbestellungZulaessig s p = none := by
  unfold wiederbestellungZulaessig
  simp [h]

end AustrianLawLean.OoeKulturFG
