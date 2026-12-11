import AustrianLawLean.ABGB.Geschaeftsfaehigkeit
import AustrianLawLean.Grundlagen.Lebensalter
import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.OTPG.Grundsaetze

/-!
# Lebendspende: Alter, Aufklärung, Einwilligung und Nachsorge (§§ 4, 8, 9 OTPG)

Fassung: RIS, geltende Fassung am 5. Dezember 2026 (Wortlaut §§ 4, 8 OTPG und § 24 ABGB erneut geprüft
am 11. Dezember 2026), CC BY 4.0. Organtransplantationsgesetz (OTPG, Gesetzesnummer 20008119): § 4
(`NOR40277942`), § 8 (`NOR40144657`), § 9 (`NOR40144658`). Anschluss: § 21 Abs 2 ABGB (Minderjährigkeit,
`ABGB/Geschaeftsfaehigkeit.lean`), §§ 902, 903 ABGB (Lebensalter, `Grundlagen/Lebensalter.lean`), § 24
Abs 2 ABGB (Entscheidungsfähigkeit, `NOR40193041`, siehe `ABGB/Erwachsenenschutz.lean`).

Zitate:
* **§ 4 Abs 1 OTPG:** „Organe dürfen nur freiwillig und unentgeltlich gespendet werden.“
* **§ 8 Abs 1 OTPG:** „Eine Organspende von Personen, die das 18. Lebensjahr noch nicht vollendet
  haben, ist unzulässig.“
* **§ 8 Abs 3 OTPG:** „Die Entnahme darf nur durchgeführt werden, wenn die/der
  Lebendspenderin/Lebendspender vor der Entnahme durch eine/einen Ärztin/Arzt umfassend und in einer
  für die/den Spenderin/Spender verständlichen Weise über die geplante Entnahme, deren Zweck, die damit
  verbundenen Risken und Folgen, […] aufgeklärt wurde und die/der Spenderin/Spender ihre/seine
  Einwilligung zur Entnahme und Testung sowie zur weiteren Verwendung des Organs erteilt hat. Die
  Aufklärung hat auch auf die Notwendigkeit regelmäßiger medizinischer Nachkontrollen zum Spenderschutz
  hinzuweisen. Die Aufklärung hat sowohl schriftlich als auch mündlich zu erfolgen. Ein allfälliger
  Verzicht auf diese ärztliche Aufklärung ist rechtsunwirksam.“
* **§ 8 Abs 4 OTPG:** „Die Einwilligung muss in schriftlicher Form festgehalten werden. Die
  Einwilligung muss datiert sein und von der/vom Spenderin/Spender unterschrieben werden. Sofern
  die/der Spenderin/Spender zur Unterschriftsleistung nicht in der Lage ist, muss die Einwilligung vor
  drei Zeuginnen/Zeugen abgegeben werden, die weder am Eingriff selbst beteiligt sind noch ein
  persönliches Interesse an der Organspende haben und die Einwilligung durch ihre/seine Unterschrift
  zu bestätigen haben. Die Einwilligung kann jederzeit schriftlich oder mündlich widerrufen werden.“
* **§ 8 Abs 5 OTPG:** „Vor der Entnahme von Organen ist die/der Lebendspenderin/Lebendspender den
  erforderlichen Untersuchungen zu unterziehen, um die physischen und psychischen Risken für ihre/seine
  Gesundheit zu beurteilen. Eine Entnahme darf nicht durchgeführt werden, wenn dadurch ein ernstes
  Risiko für das Leben oder die Gesundheit der/des Spenderin/Spenders besteht. […]“
* **§ 9 OTPG:** „Die Entnahmeeinheit ist verpflichtet, Lebendspenderinnen/Lebendspendern jedenfalls
  drei Monate nach der Spende eine Nachkontrolle anzubieten. Danach müssen Entnahmeeinheiten in dem
  Stand der medizinischen Wissenschaft entsprechenden Abständen Lebendspenderinnen/Lebendspender
  schriftlich daran erinnern, dass sie sich zum Spenderinnenschutz/Spenderschutz einer fachärztlichen
  Nachkontrolle unterziehen sollen. Dafür hat die Entnahmeeinheit für jede/jeden Lebendspenderin/Lebendspender
  einen individuellen, risikobasierten Nachsorgeplan zu erstellen und diesen der/dem Spenderin/Spender
  auszuhändigen.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 5. Dezember 2026 mit `ris.py judikatur "Organtransplantationsgesetz"` bei `Justiz`,
`Vwgh` und `Vfgh`: jeweils 0 Treffer. Keine Rechtsprechung im RIS.

## Befunde

* **Volljährig oder nie (`minderjaehrig_nie`):** Wer das 18. Lebensjahr noch nicht vollendet hat,
  darf nicht spenden. Das Modell hat keinen Parameter für eine Zustimmung der Eltern, weil § 8 Abs 1
  keine Ausnahme kennt. Welcher Tag den 18. Geburtstag bringt, entscheiden §§ 902, 903 ABGB; der Befund
  (`spende_vor_18_geburtstag_unzulaessig`).
* **Der Verzicht auf Aufklärung zählt nicht (`verzicht_ohne_wirkung`):** Ob die Spenderin auf die
  Aufklärung verzichtet, ändert nichts, denn der Verzicht ist rechtsunwirksam (§ 8 Abs 3 Satz 4).
* **Nur die Spenderin selbst (`einwilligung_hoechstpersoenlich`):** Das Gesetz verlangt die
  Einwilligung der Spenderin selbst. Das Modell hat keinen Parameter für einen Vertreter. **Anwendung**
  (nicht Wortlaut): Eine nicht entscheidungsfähige Person (§ 24 Abs 2 ABGB) kann nicht wirksam
  einwilligen; der Erwachsenenvertreter kann daher die Einwilligung nicht ersetzen.
* **Widerruf stoppt (`widerruf_stoppt`):** Nach einem Widerruf der Einwilligung ist die Entnahme nie
  zulässig.
* **Zeugen nur bei Unterschriftsunfähigkeit (`zeugen_ersetzen_unterschrift_nur_wenn_unfaehig`):**
  Fehlt die Unterschrift, genügen die drei Zeugen nur, wenn die Spenderin zur Unterschrift nicht in
  der Lage ist.
* **Alles zusammen (`zulaessig_nur_wenn`):** `zulaessig` setzt voraus: volljährig, freiwillig und
  unentgeltlich, entscheidungsfähig, Aufklärung (Arzt, umfassend, mündlich und schriftlich),
  wirksame Einwilligung in der Form des Abs 4, Untersuchungen und kein ernstes Risiko.

**Annahmen:** Das Alter ist in vollendeten Lebensjahren gegeben. Die drei Wertungen
(`freiwillig`, `aufklaerungUmfassend`, `ernstesRisiko`) haben den Typ `Grundlagen.Wertung.Wertung` mit
Voreinstellung `offen`.

## Wertungen (AP 177)

Die drei Wertungsfelder in `Spende` sind jetzt `Grundlagen.Wertung.Wertung` (`ja`, `nein`, `offen`) mit
Voreinstellung `offen`:
* `Spende.freiwillig` (§ 4 Abs 1: „Organe dürfen nur freiwillig und unentgeltlich gespendet werden“;
  früher `Bool := true`, eine stille Annahme der Freiwilligkeit).
* `Spende.aufklaerungUmfassend` (§ 8 Abs 3 Satz 1 und 2: „umfassend und in einer für die/den
  Spenderin/Spender verständlichen Weise […]“ sowie Hinweis auf regelmäßige Nachkontrollen; früher
  `Bool := false`).
* `Spende.ernstesRisiko` (§ 8 Abs 5 Satz 2: „wenn dadurch ein ernstes Risiko für das Leben oder die
  Gesundheit der/des Spenderin/Spenders besteht“; früher `Bool := false`, eine stille Verneinung des
  Risikos).

`Spende.aufklaerungOk` verknüpft die drei Tatsachenparameter (`aufklaerungDurchArzt`,
`aufklaerungMuendlich`, `aufklaerungSchriftlich`) und die Wertung `aufklaerungUmfassend` nach Kleene
(`Wertung.und`). In `Spende.ergebnis` gehen alle feststehenden Hürden (Minderjährigkeit, Gewinn/Vorteil,
fehlende Entscheidungsfähigkeit, fehlende ärztliche/mündliche/schriftliche Aufklärung, fehlende oder
widerrufene Einwilligung, Formmangel, fehlende Untersuchungen sowie feststehend verneinte Freiwilligkeit,
verneinte umfassende Aufklärung oder bejahtes ernstes Risiko) dem Offen-Ausgang `wertungOffen` vor. Hängt
die Zulässigkeit an mindestens einer offenen Wertung, liefert `Spende.ergebnis` `wertungOffen`, nie
`zulaessig` (`Spende.aufklaerungOk_mono`, `Spende.aufklaerungOk_bestimmt_bleibt`,
`Spende.zulaessigWertung_mono`, `Spende.zulaessigWertung_bestimmt_bleibt`,
`Spende.ergebnis_bestimmt_bleibt`, `offen_nie_zulaessig`). Wie bei `EMRK.Eingriff.pruefe_bestimmt_bleibt`
bleibt bei Verfeinerung ein bereits feststehendes „unzulässig“ stets unzulässig (der erstgenannte Grund
kann wechseln, wenn eine zuvor offene frühere Wertung nun als Hürde feststeht); `zulaessig` bleibt exakt
`zulaessig`.

**Verbleibende `Bool`-Parameter und ihre Einordnung:**
* `Spende.gewinnZugewendetOderVersprochen : Bool := false` (Tatsachenparameter zu § 4 Abs 1 und 2;
  Voreinstellung `false` = permissiv zugunsten der Zulässigkeit, kein Gewinn oder Vorteil angenommen).
* `Spende.entscheidungsfaehig : Bool := true` (Fähigkeits- und Statusparameter im Anschluss an § 24 Abs 2
  ABGB; Voreinstellung `true` = permissiv, stützt sich auf die gesetzliche Zweifelsvermutung bei
  Volljährigen nach § 24 Abs 2 Satz 2 ABGB: „Dies wird im Zweifel bei Volljährigen vermutet“).
* `Spende.aufklaerungDurchArzt`, `Spende.aufklaerungMuendlich`, `Spende.aufklaerungSchriftlich`,
  `Spende.eingewilligt`, `Spende.einwilligungSchriftlich`, `Spende.einwilligungDatiert`,
  `Spende.unterschrieben`, `Spende.unterschriftsunfaehig`, `Spende.untersucht` (alle `: Bool := false`;
  Tatsachen- und Formparameter zu § 8 Abs 3 bis 5; Voreinstellung `false` = streng gegen die Zulässigkeit).
* `Spende.dreiZeugenUnabhaengig : Bool := false` (Formparameter zu § 8 Abs 4 Satz 3; enthält mit
  „persönliches Interesse“ einen wertenden Anteil, hier als strenges `Bool` belassen; Voreinstellung
  `false` = streng gegen die Zulässigkeit).
* `Spende.aufklaerungVerzichtet : Bool := false` (Tatsachenparameter zu § 8 Abs 3 Satz 4, ohne
  Rechtswirkung).
* `Spende.widerrufen : Bool := false` (Tatsachen- und Verfahrensparameter zu § 8 Abs 4 Satz 4;
  Voreinstellung `false` = permissiv zugunsten der Zulässigkeit, kein Widerruf angenommen).
* Pflichtparameter ohne Voreinstellung in `Nachsorge`: `nachkontrolleAngeboten`, `schriftlichErinnert`,
  `nachsorgeplanAusgehaendigt` (Tatsachenparameter zu § 9).

## Nicht modelliert

* Die inhaltliche Beurteilung von Freiwilligkeit (§ 4 Abs 1), umfassender und verständlicher Aufklärung
  (§ 8 Abs 3) und ernstem Risiko (§ 8 Abs 5) (Wertungsfelder, vom Aufrufer zu entscheiden), sowie des
  persönlichen Interesses der Zeugen (§ 8 Abs 4 Satz 3).
* Der Kreis der Empfängerinnen und Empfänger: Das OTPG nennt in den zitierten Bestimmungen keine
  Beschränkung auf Verwandte.
* Der Inhalt der Aufklärung im Einzelnen (Aufzählung in § 8 Abs 3 Satz 1 nur gekürzt zitiert), die
  Beurteilung nach dem Stand der Wissenschaft (§ 8 Abs 2), das Angebot regelmäßiger Kontrollen
  (§ 8 Abs 5 Satz 3).
* Der Zeitpunkt „jedenfalls drei Monate nach der Spende“ in § 9: Das Modell fragt nur, ob das Angebot
  gemacht wurde, nicht wann; ebenso Abstände der schriftlichen Erinnerungen.
* Verwaltungsstrafen: `OTPG/Strafbestimmungen.lean`. Lebendspende und Strafrecht (Körperverletzung),
  Haftung, Krankenanstaltenrecht (Ethikkommission, soweit sie besteht).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.OTPG.Lebendspende

open Grundlagen

/-- Eine geplante Lebendspende. Standardwerte: Aufklärung (Tatsachen), Einwilligung, Form und Untersuchung
    fehlen (`false`), damit nichts „aus Versehen“ zulässig ist; die drei Wertungsfelder (`freiwillig`,
    `aufklaerungUmfassend`, `ernstesRisiko`) haben den Typ `Grundlagen.Wertung.Wertung` mit Voreinstellung
    `offen`; `entscheidungsfaehig` ist im Anschluss an die Zweifelsvermutung des § 24 Abs 2 Satz 2 ABGB
    bei Volljährigen mit `true` vorbelegt; das Alter hat keinen Standardwert. -/
structure Spende where
  /-- Vollendete Lebensjahre bei der Entnahme (§ 8 Abs 1). -/
  lebensalter : Nat
  /-- § 4 Abs 1: Die Spende ist freiwillig (Wertung, Voreinstellung `offen`). -/
  freiwillig : Grundlagen.Wertung.Wertung := .offen
  /-- § 4 Abs 1 und 2: Der Spenderin oder Dritten wurde ein Gewinn oder Vorteil zugewendet oder
      versprochen (Entschädigung nach § 4 Abs 3 zählt nicht, siehe `Grundsaetze`; Tatsachenparameter,
      Voreinstellung `false` = permissiv). -/
  gewinnZugewendetOderVersprochen : Bool := false
  /-- § 24 Abs 2 ABGB: Die Spenderin ist entscheidungsfähig. Das OTPG sagt das nicht in diesem
      Wortlaut; Anschluss an die allgemeine Regel zur wirksamen Einwilligung (Fähigkeits- und
      Statusparameter, Voreinstellung `true` nach der Zweifelsvermutung bei Volljährigen, § 24 Abs 2
      Satz 2 ABGB). -/
  entscheidungsfaehig : Bool := true
  /-- § 8 Abs 3 Satz 1: Eine Ärztin oder ein Arzt hat aufgeklärt (Tatsachenparameter, streng `false`). -/
  aufklaerungDurchArzt : Bool := false
  /-- § 8 Abs 3 Satz 1 und 2: Die Aufklärung war umfassend, verständlich und wies auf die
      Nachkontrollen hin (Wertung, Voreinstellung `offen`). -/
  aufklaerungUmfassend : Grundlagen.Wertung.Wertung := .offen
  /-- § 8 Abs 3 Satz 3: Die Aufklärung erfolgte mündlich (Tatsachenparameter, streng `false`). -/
  aufklaerungMuendlich : Bool := false
  /-- § 8 Abs 3 Satz 3: Die Aufklärung erfolgte schriftlich (Tatsachenparameter, streng `false`). -/
  aufklaerungSchriftlich : Bool := false
  /-- § 8 Abs 3 Satz 4: Die Spenderin hat auf die Aufklärung verzichtet. Ohne Wirkung. -/
  aufklaerungVerzichtet : Bool := false
  /-- § 8 Abs 3 Satz 1: Die Spenderin hat in Entnahme, Testung und weitere Verwendung eingewilligt
      (Tatsachenparameter, streng `false`). -/
  eingewilligt : Bool := false
  /-- § 8 Abs 4 Satz 1: Die Einwilligung ist schriftlich festgehalten (Formparameter, streng `false`). -/
  einwilligungSchriftlich : Bool := false
  /-- § 8 Abs 4 Satz 2: Die Einwilligung ist datiert (Formparameter, streng `false`). -/
  einwilligungDatiert : Bool := false
  /-- § 8 Abs 4 Satz 2: Die Spenderin hat die Einwilligung unterschrieben (Formparameter, streng `false`). -/
  unterschrieben : Bool := false
  /-- § 8 Abs 4 Satz 3: Die Spenderin ist zur Unterschrift nicht in der Lage (Tatsachenparameter,
      streng `false`). -/
  unterschriftsunfaehig : Bool := false
  /-- § 8 Abs 4 Satz 3: Die Einwilligung wurde vor drei Zeugen abgegeben, die weder am Eingriff
      beteiligt sind noch ein persönliches Interesse haben und unterschrieben haben (Formparameter mit
      wertendem Anteil, streng `false`). -/
  dreiZeugenUnabhaengig : Bool := false
  /-- § 8 Abs 4 Satz 4: Die Einwilligung wurde widerrufen (schriftlich oder mündlich;
      Verfahrensparameter, Voreinstellung `false` = permissiv). -/
  widerrufen : Bool := false
  /-- § 8 Abs 5 Satz 1: Die erforderlichen Untersuchungen wurden durchgeführt (Tatsachenparameter,
      streng `false`). -/
  untersucht : Bool := false
  /-- § 8 Abs 5 Satz 2: Die Entnahme brächte ein ernstes Risiko für Leben oder Gesundheit
      (Wertung, Voreinstellung `offen`). -/
  ernstesRisiko : Grundlagen.Wertung.Wertung := .offen
  deriving DecidableEq, Repr

/-- Informationsordnung auf `Spende`: `s'` verfeinert `s`, wenn die drei Wertungsfelder (`freiwillig`,
    `aufklaerungUmfassend`, `ernstesRisiko`) verfeinert werden und alle übrigen Felder gleich bleiben. -/
def Spende.Verfeinert (s s' : Spende) : Prop :=
  s.lebensalter = s'.lebensalter ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.freiwillig s'.freiwillig ∧
  s.gewinnZugewendetOderVersprochen = s'.gewinnZugewendetOderVersprochen ∧
  s.entscheidungsfaehig = s'.entscheidungsfaehig ∧
  s.aufklaerungDurchArzt = s'.aufklaerungDurchArzt ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.aufklaerungUmfassend s'.aufklaerungUmfassend ∧
  s.aufklaerungMuendlich = s'.aufklaerungMuendlich ∧
  s.aufklaerungSchriftlich = s'.aufklaerungSchriftlich ∧
  s.aufklaerungVerzichtet = s'.aufklaerungVerzichtet ∧
  s.eingewilligt = s'.eingewilligt ∧
  s.einwilligungSchriftlich = s'.einwilligungSchriftlich ∧
  s.einwilligungDatiert = s'.einwilligungDatiert ∧
  s.unterschrieben = s'.unterschrieben ∧
  s.unterschriftsunfaehig = s'.unterschriftsunfaehig ∧
  s.dreiZeugenUnabhaengig = s'.dreiZeugenUnabhaengig ∧
  s.widerrufen = s'.widerrufen ∧
  s.untersucht = s'.untersucht ∧
  Grundlagen.Wertung.Wertung.Verfeinert s.ernstesRisiko s'.ernstesRisiko

/-- § 8 Abs 3 Satz 1 bis 4: Die Aufklärung genügt, wenn eine Ärztin oder ein Arzt umfassend, mündlich
    und schriftlich aufgeklärt hat (Kleene-„und“). Fehlt eine der Tatsachenvoraussetzungen, steht `nein`
    auch bei offenem `aufklaerungUmfassend` fest. Ein Verzicht ändert nichts. -/
def Spende.aufklaerungOk (s : Spende) : Grundlagen.Wertung.Wertung :=
  Grundlagen.Wertung.Wertung.und
    (Grundlagen.Wertung.Wertung.ofBool
      (s.aufklaerungDurchArzt && s.aufklaerungMuendlich && s.aufklaerungSchriftlich))
    s.aufklaerungUmfassend

/-- § 8 Abs 4 Satz 1 bis 3: Form der Einwilligung: schriftlich, datiert und entweder von der
    Spenderin unterschrieben oder, wenn sie dazu nicht in der Lage ist, vor drei unabhängigen
    Zeugen abgegeben. -/
def Spende.formOk (s : Spende) : Bool :=
  s.einwilligungSchriftlich && s.einwilligungDatiert &&
    (s.unterschrieben || (s.unterschriftsunfaehig && s.dreiZeugenUnabhaengig))

/-- Ergebnis der Prüfung einer Lebendspende. -/
inductive Ergebnis where
  /-- Keine der modellierten Hürden besteht (nicht: die Spende ist medizinisch vertretbar). -/
  | zulaessig
  /-- § 8 Abs 1: Das 18. Lebensjahr ist nicht vollendet. -/
  | unzulaessigMinderjaehrig
  /-- § 4 Abs 1 und 2: Nicht freiwillig oder Gewinn oder Vorteil. -/
  | unzulaessigNichtFreiwilligOderEntgeltlich
  /-- Anschluss an § 24 Abs 2 ABGB: Die Spenderin ist nicht entscheidungsfähig. -/
  | unzulaessigNichtEntscheidungsfaehig
  /-- § 8 Abs 3: Die Aufklärung fehlt oder genügt nicht. -/
  | unzulaessigAufklaerung
  /-- § 8 Abs 3 und 4 Satz 4: Es fehlt die Einwilligung oder sie ist widerrufen. -/
  | unzulaessigKeineEinwilligung
  /-- § 8 Abs 4 Satz 1 bis 3: Die Einwilligung hat die Form nicht gewahrt. -/
  | unzulaessigEinwilligungsform
  /-- § 8 Abs 5 Satz 1: Die erforderlichen Untersuchungen fehlen. -/
  | unzulaessigNichtUntersucht
  /-- § 8 Abs 5 Satz 2: Ernstes Risiko für Leben oder Gesundheit. -/
  | unzulaessigErnstesRisiko
  /-- §§ 4 Abs 1, 8 Abs 3, 8 Abs 5: Keine feststehende Hürde greift, aber mindestens eine der Wertungen
      `freiwillig`, `aufklaerungUmfassend` oder `ernstesRisiko` ist offen; Zulässigkeit nicht
      entschieden (AP 177). -/
  | wertungOffen
  deriving DecidableEq, Repr

/-- Ist das Ergebnis ein feststehender Unzulässigkeitsgrund? Liefert bei `zulaessig` und
    `wertungOffen` `false`. -/
def Ergebnis.unzulaessigFeststehend : Ergebnis → Bool
  | .zulaessig => false
  | .wertungOffen => false
  | _ => true

/-- Projektion eines Ergebnisses auf eine dreiwertige Zulässigkeitswertung (`ja`, `nein`, `offen`). -/
def Ergebnis.zuWertung : Ergebnis → Grundlagen.Wertung.Wertung
  | .zulaessig => .ja
  | .wertungOffen => .offen
  | _ => .nein

/-- Zwei Ergebnisse sind gleich bis auf den konkret erstgenannten Unzulässigkeitsgrund. -/
def Ergebnis.GleichBisAufGrund (e e' : Ergebnis) : Prop :=
  e = e' ∨ (e.unzulaessigFeststehend = true ∧ e'.unzulaessigFeststehend = true)

/-- Prüfung der Lebendspende nach §§ 4 und 8. Alle feststehenden Hürden werden vor dem Offen-Ausgang
    `wertungOffen` geprüft; die Reihenfolge der Hürden ist eine Wahl des Modells (für `zulaessig` kommt
    es darauf nicht an, `zulaessig_nur_wenn`). -/
def Spende.ergebnis (s : Spende) : Ergebnis :=
  if s.lebensalter < 18 then .unzulaessigMinderjaehrig
  else if s.freiwillig == .nein || s.gewinnZugewendetOderVersprochen then
    .unzulaessigNichtFreiwilligOderEntgeltlich
  else if !s.entscheidungsfaehig then .unzulaessigNichtEntscheidungsfaehig
  else if s.aufklaerungOk == .nein then .unzulaessigAufklaerung
  else if !s.eingewilligt || s.widerrufen then .unzulaessigKeineEinwilligung
  else if !s.formOk then .unzulaessigEinwilligungsform
  else if !s.untersucht then .unzulaessigNichtUntersucht
  else if s.ernstesRisiko == .ja then .unzulaessigErnstesRisiko
  else if s.freiwillig == .offen || s.aufklaerungOk == .offen || s.ernstesRisiko == .offen then
    .wertungOffen
  else .zulaessig

/-- **Satz (Monotonie von `Spende.aufklaerungOk`, AP 177).** -/
theorem Spende.aufklaerungOk_mono {s s' : Spende} (h : s.Verfeinert s') :
    Grundlagen.Wertung.Wertung.Verfeinert s.aufklaerungOk s'.aufklaerungOk := by
  obtain ⟨_, _, _, _, ha, hu, hm, hsch, _, _, _, _, _, _, _, _, _, _⟩ := h
  unfold Spende.aufklaerungOk
  rw [← ha, ← hm, ← hsch]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _) hu

/-- **Satz (bestimmt bleibt bestimmt, `Spende.aufklaerungOk`, AP 177).** -/
theorem Spende.aufklaerungOk_bestimmt_bleibt {s s' : Spende} (h : s.Verfeinert s')
    (hb : s.aufklaerungOk ≠ .offen) : s'.aufklaerungOk = s.aufklaerungOk :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (Spende.aufklaerungOk_mono h) hb).symm

/-- Hilfssatz: `s.ergebnis.zuWertung` entspricht der Kleene-Konjunktion aller Tatsachenhürden und der
    drei Wertungen (`freiwillig`, `aufklaerungOk`, `nicht ernstesRisiko`). -/
private theorem Spende.zuWertung_eq_kleene (s : Spende) :
    s.ergebnis.zuWertung =
      Grundlagen.Wertung.Wertung.und
        (Grundlagen.Wertung.Wertung.ofBool
          (!(s.lebensalter < 18) && !s.gewinnZugewendetOderVersprochen &&
            s.entscheidungsfaehig && s.eingewilligt && !s.widerrufen &&
            s.formOk && s.untersucht))
        (Grundlagen.Wertung.Wertung.und s.freiwillig
          (Grundlagen.Wertung.Wertung.und s.aufklaerungOk
            (Grundlagen.Wertung.Wertung.nicht s.ernstesRisiko))) := by
  unfold Spende.ergebnis
  by_cases h1 : s.lebensalter < 18
  · simp [h1, Ergebnis.zuWertung, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
  · simp only [h1, ↓reduceIte, decide_false, Bool.not_false, Bool.true_and]
    cases s.gewinnZugewendetOderVersprochen
    · simp only [Bool.not_false, Bool.true_and, Bool.or_false]
      cases s.entscheidungsfaehig
      · cases s.freiwillig <;>
          simp [Ergebnis.zuWertung, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
      · simp only [Bool.not_true, Bool.true_and, Bool.false_eq_true, ↓reduceIte]
        cases s.eingewilligt
        · cases s.freiwillig <;> cases s.aufklaerungOk <;>
            simp [Ergebnis.zuWertung, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
        · simp only [Bool.not_true, Bool.false_or, Bool.true_and]
          cases s.widerrufen
          · simp only [Bool.not_false, Bool.true_and, Bool.false_eq_true, ↓reduceIte]
            cases s.formOk
            · cases s.freiwillig <;> cases s.aufklaerungOk <;>
                simp [Ergebnis.zuWertung, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
            · simp only [Bool.not_true, Bool.true_and, Bool.false_eq_true, ↓reduceIte]
              cases s.untersucht
              · cases s.freiwillig <;> cases s.aufklaerungOk <;>
                  simp [Ergebnis.zuWertung, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
              · cases s.freiwillig <;> cases s.aufklaerungOk <;> cases s.ernstesRisiko <;> rfl
          · cases s.freiwillig <;> cases s.aufklaerungOk <;>
              simp [Ergebnis.zuWertung, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
    · simp [Ergebnis.zuWertung, Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]

/-- **Satz (Monotonie der Zulässigkeitswertung, AP 177):** Verfeinerung der drei Wertungsfelder
    verfeinert `s.ergebnis.zuWertung`. -/
theorem Spende.zulaessigWertung_mono {s s' : Spende} (h : s.Verfeinert s') :
    Grundlagen.Wertung.Wertung.Verfeinert s.ergebnis.zuWertung s'.ergebnis.zuWertung := by
  have haok := Spende.aufklaerungOk_mono h
  obtain ⟨hl, hf, hg, he, _, _, _, _, _, hei, hws, hwd, hun, hunf, hdz, hwi, hnt, hr⟩ := h
  have hform : s'.formOk = s.formOk := by
    simp [Spende.formOk, hws, hwd, hun, hunf, hdz]
  rw [Spende.zuWertung_eq_kleene s, Spende.zuWertung_eq_kleene s',
      ← hl, ← hg, ← he, ← hei, ← hwi, hform, ← hnt]
  exact Grundlagen.Wertung.Wertung.und_mono (Grundlagen.Wertung.Wertung.verfeinert_refl _)
    (Grundlagen.Wertung.Wertung.und_mono hf
      (Grundlagen.Wertung.Wertung.und_mono haok (Grundlagen.Wertung.Wertung.nicht_mono hr)))

/-- **Satz (bestimmt bleibt bestimmt, Zulässigkeitswertung, AP 177).** -/
theorem Spende.zulaessigWertung_bestimmt_bleibt {s s' : Spende} (h : s.Verfeinert s')
    (hb : s.ergebnis.zuWertung ≠ .offen) : s'.ergebnis.zuWertung = s.ergebnis.zuWertung :=
  (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (Spende.zulaessigWertung_mono h) hb).symm

/-- **Satz (bestimmt bleibt bestimmt, `Spende.ergebnis`, AP 177):** Ist das Ergebnis bei offenen
    Wertungen schon bestimmt (nicht `wertungOffen`), bleibt `zulaessig` exakt `zulaessig` und ein
    feststehendes „unzulässig“ bleibt bei jeder Verfeinerung unzulässig (bis auf den erstgenannten
    Grund). -/
theorem Spende.ergebnis_bestimmt_bleibt {s s' : Spende} (h : s.Verfeinert s')
    (hb : s.ergebnis ≠ .wertungOffen) : s.ergebnis.GleichBisAufGrund s'.ergebnis := by
  have hz : s.ergebnis.zuWertung ≠ .offen := by
    cases he : s.ergebnis <;> simp [Ergebnis.zuWertung, he] at hb ⊢
  have heq := Spende.zulaessigWertung_bestimmt_bleibt h hz
  cases h1 : s.ergebnis <;> cases h2 : s'.ergebnis <;>
    simp_all [Ergebnis.zuWertung, Ergebnis.GleichBisAufGrund, Ergebnis.unzulaessigFeststehend]

/-- **Satz (offene Wertung ergibt nie `zulaessig`, AP 177):** Bleibt mindestens eine der Wertungen
    `freiwillig`, `aufklaerungUmfassend` oder `ernstesRisiko` offen, liefert `Spende.ergebnis` nie
    `zulaessig`. -/
theorem offen_nie_zulaessig (s : Spende)
    (ho : s.freiwillig = .offen ∨ s.aufklaerungUmfassend = .offen ∨ s.ernstesRisiko = .offen) :
    s.ergebnis ≠ .zulaessig := by
  intro hz
  unfold Spende.ergebnis at hz
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  rename_i h1 h2 h3 h4 h5 h6 h7 h8 h9
  rcases ho with hf | ha | hr
  · simp [hf] at h9
  · have : s.aufklaerungOk = .nein ∨ s.aufklaerungOk = .offen := by
      unfold Spende.aufklaerungOk
      rw [ha]
      cases (s.aufklaerungDurchArzt && s.aufklaerungMuendlich && s.aufklaerungSchriftlich) <;>
        simp [Grundlagen.Wertung.Wertung.ofBool, Grundlagen.Wertung.Wertung.und]
    rcases this with hn | ho'
    · simp [hn] at h4
    · simp [ho'] at h9
  · simp [hr] at h9

/-- Befund (§ 8 Abs 1, mit § 21 Abs 2 ABGB): Wer minderjährig ist, darf nicht spenden, was sonst
    erfüllt ist. -/
theorem minderjaehrig_nie (s : Spende)
    (h : ABGB.Geschaeftsfaehigkeit.minderjaehrig s.lebensalter = true) :
    s.ergebnis = .unzulaessigMinderjaehrig := by
  have h' : s.lebensalter < 18 := of_decide_eq_true h
  simp [Spende.ergebnis, h']

/-- Befund (§ 8 Abs 1, §§ 902, 903 ABGB): Rechnet man das Alter aus Geburtsdatum und Stichtag
    (`Datum.lebensalter`), so ist die Spende vor dem 18. Geburtstag unzulässig. Die Gegenrichtung (ab dem Geburtstag
    nicht mehr aus Altersgründen unzulässig) steht in `ergebnis`, nicht in diesem Satz. -/
theorem spende_vor_18_geburtstag_unzulaessig (geb stichtag : Datum) (s : Spende)
    (h : Datum.lebensalter geb stichtag < 18) :
    { s with lebensalter := Datum.lebensalter geb stichtag }.ergebnis = .unzulaessigMinderjaehrig := by
  simp [Spende.ergebnis, h]

/-- Befund (§ 8 Abs 3 Satz 4): Ein Verzicht auf die Aufklärung ändert am Ergebnis nichts. -/
theorem verzicht_ohne_wirkung (s : Spende) (b : Bool) :
    { s with aufklaerungVerzichtet := b }.ergebnis = s.ergebnis := by
  simp [Spende.ergebnis, Spende.aufklaerungOk, Spende.formOk]

/-- Befund (§ 8 Abs 4 Satz 4): Nach dem Widerruf ist die Entnahme nie zulässig. -/
theorem widerruf_stoppt (s : Spende) (h : s.widerrufen = true) : s.ergebnis ≠ .zulaessig := by
  intro hz
  unfold Spende.ergebnis at hz
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  split at hz <;> try contradiction
  rename_i h5
  simp_all

/-- Befund (§ 8 Abs 4 Satz 3): Ohne Unterschrift und ohne Unterschriftsunfähigkeit hilft auch die
    Anwesenheit dreier Zeugen nicht. -/
theorem zeugen_ersetzen_unterschrift_nur_wenn_unfaehig (s : Spende)
    (h1 : s.unterschrieben = false) (h2 : s.unterschriftsunfaehig = false) :
    s.formOk = false := by
  simp [Spende.formOk, h1, h2]

/-- Befund: Es gibt keine Vertreter im Modell; die Einwilligung steht nur in der Hand der
    entscheidungsfähigen Spenderin. Ist sie nicht entscheidungsfähig (und volljährig, ohne
    feststehende Unfreiwilligkeit und unentgeltlich), ist die Entnahme unzulässig, was sonst erfüllt ist. -/
theorem einwilligung_hoechstpersoenlich (s : Spende) (h18 : 18 ≤ s.lebensalter)
    (hf : s.freiwillig ≠ .nein) (hg : s.gewinnZugewendetOderVersprochen = false)
    (he : s.entscheidungsfaehig = false) :
    s.ergebnis = .unzulaessigNichtEntscheidungsfaehig := by
  have : ¬ s.lebensalter < 18 := by omega
  have hfn : (s.freiwillig == .nein) = false := beq_false_of_ne hf
  simp [Spende.ergebnis, this, hfn, hg, he]

/-- Befund: `zulaessig` setzt alle Voraussetzungen zugleich voraus (einschließlich entschiedener
    Wertungen `freiwillig = .ja`, `aufklaerungOk = .ja` und `ernstesRisiko = .nein`). -/
theorem zulaessig_nur_wenn (s : Spende) (h : s.ergebnis = .zulaessig) :
    18 ≤ s.lebensalter ∧ s.freiwillig = .ja ∧ s.gewinnZugewendetOderVersprochen = false ∧
    s.entscheidungsfaehig = true ∧ s.aufklaerungOk = .ja ∧ s.eingewilligt = true ∧
    s.widerrufen = false ∧ s.formOk = true ∧ s.untersucht = true ∧ s.ernstesRisiko = .nein := by
  unfold Spende.ergebnis at h
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  split at h <;> try contradiction
  rename_i h1 h2 h3 h4 h5 h6 h7 h8 h9
  cases hf : s.freiwillig <;> cases ha : s.aufklaerungOk <;> cases hr : s.ernstesRisiko <;> simp_all

/-- Nachsorge nach § 9. -/
structure Nachsorge where
  /-- § 9 Satz 1: Eine Nachkontrolle wurde (jedenfalls nach drei Monaten) angeboten. -/
  nachkontrolleAngeboten : Bool
  /-- § 9 Satz 2: Die Spenderin wird in den gebotenen Abständen schriftlich erinnert. -/
  schriftlichErinnert : Bool
  /-- § 9 Satz 3: Ein individueller, risikobasierter Nachsorgeplan wurde erstellt und der
      Spenderin ausgehändigt. -/
  nachsorgeplanAusgehaendigt : Bool
  deriving DecidableEq, Repr

/-- § 9: Die Entnahmeeinheit hat ihre Pflichten erfüllt, wenn alle drei Teile erfüllt sind. -/
def Nachsorge.erfuellt (n : Nachsorge) : Bool :=
  n.nachkontrolleAngeboten && n.schriftlichErinnert && n.nachsorgeplanAusgehaendigt

/-- Ein vollständiger Fall: volljährig, schriftlich und unterschrieben eingewilligt, untersucht;
    Annahmen: entscheidungsfähig (`entscheidungsfaehig := true`, Zweifelsvermutung bei Volljährigen nach
    § 24 Abs 2 Satz 2 ABGB) sowie die drei Wertungsfelder freiwillig (`.ja`), umfassend aufgeklärt (`.ja`)
    und kein ernstes Risiko (`.nein`). -/
def vollstaendig : Spende :=
  { lebensalter := 40, freiwillig := .ja, aufklaerungDurchArzt := true, aufklaerungUmfassend := .ja,
    aufklaerungMuendlich := true, aufklaerungSchriftlich := true, eingewilligt := true,
    einwilligungSchriftlich := true, einwilligungDatiert := true, unterschrieben := true,
    untersucht := true, ernstesRisiko := .nein }

/-- Die Spenderin kann nicht unterschreiben; drei unabhängige Zeugen bestätigen (§ 8 Abs 4
    Satz 3). -/
def mitZeugen : Spende :=
  { vollstaendig with unterschrieben := false, unterschriftsunfaehig := true,
                      dreiZeugenUnabhaengig := true }

/-- Geboren am 6. Dezember 2008. -/
def geburt : Datum := ⟨2008, 12, 6⟩

/-- Nicht-Leerheit: Jeder Ausgang kommt vor (einschließlich `wertungOffen` bei offenen Wertungen),
    auch die Einwilligung mit drei Zeugen bei Unterschriftsunfähigkeit, und der 18. Geburtstag am
    6. Dezember 2026. -/
example :
    vollstaendig.ergebnis = .zulaessig ∧
    { vollstaendig with lebensalter := 17 }.ergebnis = .unzulaessigMinderjaehrig ∧
    { vollstaendig with freiwillig := .nein }.ergebnis = .unzulaessigNichtFreiwilligOderEntgeltlich ∧
    { vollstaendig with freiwillig := .offen }.ergebnis = .wertungOffen ∧
    { vollstaendig with gewinnZugewendetOderVersprochen := true }.ergebnis
      = .unzulaessigNichtFreiwilligOderEntgeltlich ∧
    { vollstaendig with entscheidungsfaehig := false }.ergebnis
      = .unzulaessigNichtEntscheidungsfaehig ∧
    { vollstaendig with aufklaerungSchriftlich := false }.ergebnis = .unzulaessigAufklaerung ∧
    { vollstaendig with aufklaerungUmfassend := .nein }.ergebnis = .unzulaessigAufklaerung ∧
    { vollstaendig with aufklaerungUmfassend := .offen }.ergebnis = .wertungOffen ∧
    { vollstaendig with aufklaerungSchriftlich := false, aufklaerungVerzichtet := true }.ergebnis
      = .unzulaessigAufklaerung ∧
    { vollstaendig with eingewilligt := false }.ergebnis = .unzulaessigKeineEinwilligung ∧
    { vollstaendig with widerrufen := true }.ergebnis = .unzulaessigKeineEinwilligung ∧
    { vollstaendig with einwilligungDatiert := false }.ergebnis = .unzulaessigEinwilligungsform ∧
    mitZeugen.ergebnis = .zulaessig ∧
    { vollstaendig with untersucht := false }.ergebnis = .unzulaessigNichtUntersucht ∧
    { vollstaendig with ernstesRisiko := .ja }.ergebnis = .unzulaessigErnstesRisiko ∧
    { vollstaendig with ernstesRisiko := .offen }.ergebnis = .wertungOffen ∧
    { vollstaendig with ernstesRisiko := .offen, untersucht := false }.ergebnis
      = .unzulaessigNichtUntersucht ∧
    { vollstaendig with lebensalter := Datum.lebensalter geburt ⟨2026, 12, 5⟩ }.ergebnis
      = .unzulaessigMinderjaehrig ∧
    { vollstaendig with lebensalter := Datum.lebensalter geburt ⟨2026, 12, 6⟩ }.ergebnis
      = .zulaessig := by
  decide

/-- Nicht-Leerheit von `Spende.aufklaerungOk_bestimmt_bleibt`, `Spende.zulaessigWertung_bestimmt_bleibt`,
    `Spende.ergebnis_bestimmt_bleibt` und `offen_nie_zulaessig`. -/
example :
    let s : Spende := { vollstaendig with aufklaerungSchriftlich := false, aufklaerungUmfassend := .offen }
    let s' : Spende := { s with aufklaerungUmfassend := .ja }
    s'.aufklaerungOk = s.aufklaerungOk ∧
    s'.ergebnis.zuWertung = s.ergebnis.zuWertung ∧
    s.ergebnis.GleichBisAufGrund s'.ergebnis :=
  ⟨Spende.aufklaerungOk_bestimmt_bleibt
     ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide),
   Spende.zulaessigWertung_bestimmt_bleibt
     ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide),
   Spende.ergebnis_bestimmt_bleibt
     ⟨rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _, rfl, rfl, rfl,
      Grundlagen.Wertung.Wertung.offen_verfeinert _, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl, rfl,
      rfl, Grundlagen.Wertung.Wertung.verfeinert_refl _⟩ (by decide)⟩

example : ({ vollstaendig with ernstesRisiko := .offen } : Spende).ergebnis ≠ .zulaessig :=
  offen_nie_zulaessig _ (Or.inr (Or.inr rfl))

/-- Nachsorge: vollständig und unvollständig. -/
example :
    ({ nachkontrolleAngeboten := true, schriftlichErinnert := true,
       nachsorgeplanAusgehaendigt := true } : Nachsorge).erfuellt = true ∧
    ({ nachkontrolleAngeboten := true, schriftlichErinnert := true,
       nachsorgeplanAusgehaendigt := false } : Nachsorge).erfuellt = false := by
  decide

end AustrianLawLean.OTPG.Lebendspende
