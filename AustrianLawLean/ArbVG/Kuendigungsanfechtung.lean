import AustrianLawLean.Grundlagen.WertungSchnittstelle

/-!
# Kündigungsanfechtung im Betrieb mit Betriebsrat (§§ 105, 107 ArbVG)

Fassung: RIS, geltende Fassung am 4. Dezember 2026. Arbeitsverfassungsgesetz (ArbVG) § 105
(`NOR40245727`), § 107 (`NOR40123098`).

Zitate:
* **§ 105 Abs 1 ArbVG:** „Der Betriebsinhaber hat vor jeder Kündigung eines Arbeitnehmers den
  Betriebsrat zu verständigen, der innerhalb einer Woche hierzu Stellung nehmen kann.“
* **§ 105 Abs 2 Satz 2 ArbVG:** „Eine vor Ablauf dieser Frist ausgesprochene Kündigung ist
  rechtsunwirksam, es sei denn, dass der Betriebsrat eine Stellungnahme bereits abgegeben hat.“
* **§ 105 Abs 3 ArbVG** (gekürzt): „Die Kündigung kann beim Gericht angefochten werden, wenn 1. die
  Kündigung a) wegen des Beitrittes oder der Mitgliedschaft des Arbeitnehmers zu Gewerkschaften; b)
  wegen seiner Tätigkeit in Gewerkschaften; c) wegen Einberufung der Betriebsversammlung durch den
  Arbeitnehmer; d) wegen seiner Tätigkeit als Mitglied des Wahlvorstandes, einer Wahlkommission oder
  als Wahlzeuge; e) wegen seiner Bewerbung um eine Mitgliedschaft zum Betriebsrat oder wegen einer
  früheren Tätigkeit im Betriebsrat; f) wegen seiner Tätigkeit als Mitglied der Schlichtungsstelle;
  g) wegen seiner Tätigkeit als Sicherheitsvertrauensperson, Sicherheitsfachkraft oder
  Arbeitsmediziner […]; h) wegen der bevorstehenden Einberufung des Arbeitnehmers zum Präsenz- oder
  Ausbildungsdienst oder Zuweisung zum Zivildienst […]; i) wegen der offenbar nicht unberechtigten
  Geltendmachung vom Arbeitgeber in Frage gestellter Ansprüche aus dem Arbeitsverhältnis durch den
  Arbeitnehmer; j) wegen seiner Tätigkeit als Sprecher gemäß § 177 Abs. 1 erfolgt ist oder 2. die
  Kündigung sozial ungerechtfertigt und der gekündigte Arbeitnehmer bereits sechs Monate im Betrieb
  oder Unternehmen, dem der Betrieb angehört, beschäftigt ist. Sozial ungerechtfertigt ist eine
  Kündigung, die wesentliche Interessen des Arbeitnehmers beeinträchtigt, es sei denn, der
  Betriebsinhaber erbringt den Nachweis, dass die Kündigung a) durch Umstände, die in der Person des
  Arbeitnehmers gelegen sind und die betrieblichen Interessen nachteilig berühren oder b) durch
  betriebliche Erfordernisse, die einer Weiterbeschäftigung des Arbeitnehmers entgegenstehen,
  begründet ist.“
* **§ 105 Abs 3c ArbVG:** „Hat der Betriebsrat gegen eine Kündigung gemäß Abs. 3 Z 2 lit. b
  ausdrücklich Widerspruch erhoben, so ist die Kündigung des Arbeitnehmers sozial ungerechtfertigt,
  wenn ein Vergleich sozialer Gesichtspunkte für den Gekündigten eine größere soziale Härte als für
  andere Arbeitnehmer des gleichen Betriebes und derselben Tätigkeitssparte, deren Arbeit der
  Gekündigte zu leisten fähig und willens ist, ergibt.“
* **§ 105 Abs 4 ArbVG** (Auszug): „Der Betriebsrat kann auf Verlangen des gekündigten Arbeitnehmers
  binnen einer Woche nach Verständigung vom Ausspruch der Kündigung diese beim Gericht anfechten,
  wenn er der Kündigungsabsicht ausdrücklich widersprochen hat. Kommt der Betriebsrat dem Verlangen
  des Arbeitnehmers nicht nach, so kann dieser innerhalb von zwei Wochen nach Ablauf der für den
  Betriebsrat geltenden Frist die Kündigung selbst beim Gericht anfechten. Hat der Betriebsrat
  innerhalb der Frist des Abs. 1 keine Stellungnahme abgegeben, so kann der Arbeitnehmer innerhalb
  von zwei Wochen nach Zugang der Kündigung diese beim Gericht selbst anfechten; in diesem Fall ist
  ein Vergleich sozialer Gesichtspunkte im Sinne des Abs. 3c nicht vorzunehmen. […] Hat der
  Betriebsrat der beabsichtigten Kündigung innerhalb der in Abs. 1 genannten Frist ausdrücklich
  zugestimmt, so kann der Arbeitnehmer innerhalb von zwei Wochen nach Zugang der Kündigung diese beim
  Gericht anfechten, soweit Abs. 6 nicht anderes bestimmt.“
* **§ 105 Abs 5 ArbVG:** „Insoweit sich der Kläger im Zuge des Verfahrens auf einen Anfechtungsgrund
  im Sinne des Abs. 3 Z 1 beruft, hat er diesen glaubhaft zu machen. Die Anfechtungsklage ist
  abzuweisen, wenn bei Abwägung aller Umstände eine höhere Wahrscheinlichkeit dafür spricht, dass ein
  anderes vom Arbeitgeber glaubhaft gemachtes Motiv für die Kündigung ausschlaggebend war.“
* **§ 105 Abs 6 ArbVG:** „Hat der Betriebsrat der beabsichtigten Kündigung innerhalb der in Abs. 1
  genannten Frist ausdrücklich zugestimmt, so kann die Kündigung gemäß Abs. 3 Z 2 nicht angefochten
  werden.“
* **§ 105 Abs 7 ArbVG:** „Gibt das Gericht der Anfechtungsklage statt, so ist die Kündigung
  rechtsunwirksam.“
* **§ 107 ArbVG:** „In Betrieben, in denen Betriebsräte zu errichten sind, solche aber nicht
  bestehen, kann der betroffene Arbeitnehmer binnen zwei Wochen nach Zugang der Kündigung oder der
  Entlassung diese beim Gericht anfechten. § 105 Abs. 4a ist anzuwenden.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt (Review 6. 12. 2026): OGH zu § 105 ArbVG (Rechtssätze). „Wesentliche Interessen“ und der
Vergleich sozialer Gesichtspunkte sind unbestimmte Rechtsbegriffe, die das Gericht im Einzelfall
füllt; sie sind hier Parameter (die Wertung „wesentliche Interessen beeinträchtigt“ seit AP 209c vom Typ
`Grundlagen.Wertung.Wertung` mit Voreinstellung `offen`). Die Rechtssätze zeigen, wie das Gericht sie füllt.

* **OGH RS0109390** (ECLI:AT:OGH0002:1998:RS0109390, zuletzt 2013-11-29): „Als "keine Stellungnahme"
  ist jede Stellungnahme des Betriebsrates anzusehen, die weder als ausdrücklicher Widerspruch, noch
  als ausdrückliche Zustimmung zu qualifizieren ist.“ Das ist die Bedeutung von
  `BrStellung.keineStellungnahme`.
* **OGH RS0052036** (zuletzt 2022-04-22): „Im Fall des rechtzeitigen Widerspruches des Betriebsrates
  gegen die Kündigungsabsicht hat der Arbeitnehmer nur ein subsidiäres Anfechtungsrecht (§ 48
  ASGG).“ **RS0102517** (zuletzt 2022-08-31): Das Verlangen des Arbeitnehmers auf Anfechtung könne
  „bereits vor Beginn der Anfechtungsfrist gestellt werden“, es müsse „nur mit dem Kündigungsfall in
  einem zeitlichen und rechtlichen Zusammenhang stehen“. **RS0133000** (zuletzt 2020-01-24): „Das
  Recht auf Kündigungsanfechtung geht auch dann nicht auf den Arbeitnehmer über, wenn sich
  herausstellt, dass der Betriebsrat einem (tatsächlich nicht gestellten) Verlangen auf Anfechtung
  der Kündigung jedenfalls nicht entsprochen hätte.“ Im Modell: `arbeitnehmerLetzterTag`.
* **OGH RS0116698** (zuletzt 2025-11-27): Bei der Anfechtung wegen Sozialwidrigkeit sei zunächst zu
  prüfen, ob wesentliche Interessen beeinträchtigt werden, dann das Vorliegen von
  Rechtfertigungsgründen und eine Interessenabwägung; wer weiterbeschäftigt werden könne, dem sei
  ein freier Arbeitsplatz anzubieten („Unterlässt der Arbeitgeber dieses Anbot, so ist die
  Kündigung sozial ungerechtfertigt.“). **RS0051942** (zuletzt 2025-11-27): Die Kündigung sei nur
  gerechtfertigt, wenn im gesamten Betrieb „gerade für den betroffenen Arbeitnehmer kein Bedarf
  mehr gegeben ist“. Beides füllt die Parameter `personRechtfertigt` und `betriebRechtfertigt` und
  ist im Modell nicht abgebildet; **RS0051818** verlangt zudem eine Abwägung der Interessen, wenn
  Umstände in der Person betriebliche Interessen berühren (siehe `Nicht modelliert`).

## Spannungen

### Nach Widerspruch ficht der Arbeitnehmer nur an, wenn er den Betriebsrat vorher verlangt hat
**Art:** Höchstgericht

**Wortlaut:** § 105 Abs 4 ArbVG: „Kommt der Betriebsrat dem Verlangen des Arbeitnehmers nicht nach, so kann dieser innerhalb von zwei Wochen nach Ablauf der für den Betriebsrat geltenden Frist die Kündigung selbst beim Gericht anfechten“ (`NOR40245727`). Ob das Recht auch entsteht, wenn der Arbeitnehmer nie verlangt hat, sagt der Wortlaut nicht ausdrücklich.

**Rechtsprechung:** OGH, RS0133000: Das Recht „geht auch dann nicht auf den Arbeitnehmer über, wenn sich herausstellt, dass der Betriebsrat einem (tatsächlich nicht gestellten) Verlangen auf Anfechtung der Kündigung jedenfalls nicht entsprochen hätte“; RS0052036: nur ein „subsidiäres Anfechtungsrecht“.

**Modell:** `arbeitnehmerLetzterTag` gibt nach Widerspruch ohne Verlangen `none` (kein Anfechtungsrecht des Arbeitnehmers); der Unterschied steht in `ohne_verlangen_kein_recht` und `mit_verlangen_wie_letzterTag`.

## Befunde

* **Zustimmung des Betriebsrats schließt die Sozialwidrigkeit aus
  (`zustimmung_schliesst_sozialwidrigkeit_aus`):** Hat der Betriebsrat der Kündigung innerhalb
  einer Woche ausdrücklich zugestimmt, kann sie wegen Sozialwidrigkeit nicht angefochten werden
  (Abs 6). Die Anfechtung wegen eines verpönten Motivs bleibt möglich
  (`motiv_unabhaengig_vom_betriebsrat`).
* **Sechs Monate Wartezeit (`wartezeit_sechs_monate`):** Wer weniger als sechs Monate im Betrieb oder
  Unternehmen ist, kann wegen Sozialwidrigkeit nicht anfechten.
* **Sozialvergleich nur nach Widerspruch (`sozialvergleich_nur_nach_widerspruch`):** Nur wenn der
  Betriebsrat ausdrücklich widersprochen hat, ist ein Vergleich sozialer Gesichtspunkte vorzunehmen;
  sonst ist er für das Ergebnis ohne Bedeutung.
* **Fristen (`frist_ohne_widerspruch_zwei_wochen`, `frist_mit_widerspruch_laenger`):** Ohne
  Widerspruch hat der Arbeitnehmer zwei Wochen ab Zugang. Hat der Betriebsrat widersprochen, hat
  der Betriebsrat eine Woche ab Verständigung, der Arbeitnehmer danach noch zwei Wochen, also drei
  Wochen ab der Verständigung, aber nur, wenn er den Betriebsrat zur Anfechtung verlangt hat
  (`ohne_verlangen_kein_recht`, RS0133000); die Frist läuft damit nie kürzer als ohne Widerspruch.
* **Kündigung vor Ablauf der Wochenfrist (`kuendigung_vor_ablauf_unwirksam`):** Eine Kündigung
  innerhalb der Woche, in der der Betriebsrat Stellung nehmen kann, ist rechtsunwirksam, außer er hat
  schon Stellung genommen (§ 105 Abs 2).

**Annahmen:** Zeitpunkte sind ganze Tage; Tag 0 ist der Zugang der Kündigung. Eine Frist von „einer
Woche“ oder „zwei Wochen“ endet mit dem Ablauf des 7. bzw. 14. Tages; die Berechnung nach
Kalender, Wochenenden und Feiertagen ist nicht modelliert. Der Betriebsrat wird am Tag der
Verständigung vom Ausspruch (`verstaendigung`) informiert; der Normalfall ist Tag 0.

* **Wesentliche Interessen sind eine Wertung, `offen` ist nicht „nein“ (AP 209c, `sozial`, `ausgang`, `sozial_wie_bisher`,
  `ausgang_wie_bisher`, `sozial_monoton_exakt`, `ausgang_monoton_exakt`):** Ob die Kündigung wesentliche Interessen des
  Arbeitnehmers beeinträchtigt (§ 105 Abs 3 Z 2 Satz 2), war ein `Bool := false`; ohne Angabe lieferte die Prüfung still
  „keine wesentliche Beeinträchtigung“, also keine Sozialwidrigkeit. Jetzt ist es eine `Wertung` (Voreinstellung `offen`). Was
  aus den Tatsachen feststeht, geht vor: Wartezeit nicht erfüllt und Zustimmung des Betriebsrats (Abs 6) entscheiden auch bei
  offener Wertung. Sonst ist `sozial` bei offener Wertung `Sozial.wesentlicheInteressenOffen`, und `ausgang` hat den
  Offen-Ausgang `Ausgang.sozialwidrigkeitOffen`; steht aber schon fest, dass der Betriebsinhaber die Kündigung rechtfertigt
  (Person oder Betrieb, ohne den Härtevergleich des Abs 3c), ist die Kündigung bei jeder Entscheidung der Wertung nicht
  sozialwidrig: `ohneErfolgImModell` mit dem Grund `wesentlicheInteressenOffen`. Mit entschiedener Wertung rechnet alles wie
  bisher. Monotonie und Exaktheit sind in der Sprache von `Grundlagen.WertungSchnittstelle` bewiesen (bei `ausgang` bis auf den
  Grund einer Erfolglosigkeit, `Ausgang.GleichBisAufGrund`). Die übrigen Felder (`personRechtfertigt`, `betriebRechtfertigt`,
  `sozialvergleichHaerter`, `anderesMotivWahrscheinlicher`) sind weiter `Bool` mit Voreinstellung `false` (Nachweise und
  Würdigungen des Verfahrens, nicht in diesem Paket umgestellt).

## Nicht modelliert

* Entlassungsanfechtung (§ 106, auch in § 107 für Betriebe ohne Betriebsrat), Anfechtung bei einem Ausbleiben der Klage des Betriebsrats auf
  Verlangen des Arbeitnehmers im Einzelnen, Klagsrücknahme durch den Betriebsrat (Abs 4 Satz 5),
  Wirkung der Klage bei einem unzuständigen Gericht (Abs 4a), Rechtsfolgen und Fortsetzung des
  Arbeitsverhältnisses nach Abs 7 sowie die Kündigungsfrist selbst (nicht vom ArbVG geregelt).
* Ältere Arbeitnehmer und Nachtschwerarbeiter (Abs 3a, 3b) und der Sozialvergleich selbst (ein
  Parameter). Ob eine Stellungnahme „Stellung genommen“ im Sinn von Abs 2 Satz 2 ist, die weder
  zustimmt noch widerspricht: Für `keineStellungnahme` gilt RS0109390; dass sie zugleich die Sperre
  des Abs 2 Satz 2 beendet, folgt aus dem Wortlaut („eine Stellungnahme bereits abgegeben“) und ist
  nicht durch einen Rechtssatz belegt.
* Die Interessenabwägung nach RS0051818 und die Prüfstufen nach RS0116698 (Weiterbeschäftigung auf
  einem freien Arbeitsplatz, Kündigung als letztes Mittel): Das Modell kennt nur die Bool-Parameter.
* Die Prüfung, ob das ArbVG anwendbar ist (Betriebe mit Betriebsrat, Ausnahmen nach § 33).

Keine Rechtsauskunft. Siehe README.
-/

namespace AustrianLawLean.ArbVG.Kuendigungsanfechtung

/-- Verpönte Motive nach § 105 Abs 3 Z 1 lit a bis j. -/
inductive Motiv where
  /-- lit a: Beitritt oder Mitgliedschaft zu Gewerkschaften. -/
  | gewerkschaftBeitrittOderMitgliedschaft
  /-- lit b: Tätigkeit in Gewerkschaften. -/
  | gewerkschaftTaetigkeit
  /-- lit c: Einberufung der Betriebsversammlung. -/
  | betriebsversammlungEinberufen
  /-- lit d: Tätigkeit im Wahlvorstand, in einer Wahlkommission oder als Wahlzeuge. -/
  | wahlvorstandWahlkommissionWahlzeuge
  /-- lit e: Bewerbung um eine Mitgliedschaft zum Betriebsrat oder frühere Betriebsratstätigkeit. -/
  | betriebsratBewerbungOderFruehereTaetigkeit
  /-- lit f: Tätigkeit in der Schlichtungsstelle. -/
  | schlichtungsstelle
  /-- lit g: Tätigkeit als Sicherheitsvertrauensperson, Sicherheitsfachkraft oder
      Arbeitsmediziner. -/
  | sicherheitsvertrauenspersonUndAehnliche
  /-- lit h: bevorstehender Präsenz-, Ausbildungs- oder Zivildienst. -/
  | praesenzOderZivildienst
  /-- lit i: offenbar nicht unberechtigte Geltendmachung von Ansprüchen aus dem
      Arbeitsverhältnis. -/
  | anspruchsgeltendmachung
  /-- lit j: Tätigkeit als Sprecher nach § 177 Abs 1. -/
  | sprecher
  deriving DecidableEq, Repr

/-- Haltung des Betriebsrats zur beabsichtigten Kündigung (§ 105 Abs 1, 4, 6). -/
inductive BrStellung where
  /-- Innerhalb der Wochenfrist keine Stellungnahme (§ 105 Abs 4 Satz 4). -/
  | keineStellungnahme
  /-- Ausdrücklicher Widerspruch (§ 105 Abs 4 Satz 2). -/
  | widerspruch
  /-- Ausdrückliche Zustimmung innerhalb der Frist (§ 105 Abs 4 Satz 6, Abs 6). -/
  | zustimmung
  deriving DecidableEq, Repr

/-- Die Kündigung samt den Tatsachen, die das Gericht prüft (die Rechtsbegriffe sind Parameter). -/
structure Kuendigung where
  /-- Monate im Betrieb oder Unternehmen (§ 105 Abs 3 Z 2: mindestens sechs). -/
  monateImBetrieb : Nat
  brStellung : BrStellung
  /-- Behaupteter und glaubhaft gemachter Anfechtungsgrund nach Abs 3 Z 1 (Abs 5 Satz 1). -/
  motiv : Option Motiv := none
  /-- Abs 5 Satz 2: Ein anderes, vom Arbeitgeber glaubhaft gemachtes Motiv ist wahrscheinlicher. -/
  anderesMotivWahrscheinlicher : Bool := false
  /-- Abs 3 Z 2: Die Kündigung beeinträchtigt wesentliche Interessen des Arbeitnehmers (unbestimmter Rechtsbegriff, Wertung;
      Voreinstellung `offen`, nicht entschieden; seit AP 209c `Wertung`, früher `Bool := false`). -/
  wesentlicheInteressenBeeintraechtigt : Grundlagen.Wertung.Wertung := .offen
  /-- Abs 3 Z 2 lit a: Der Betriebsinhaber hat Umstände in der Person nachgewiesen. -/
  personRechtfertigt : Bool := false
  /-- Abs 3 Z 2 lit b: Der Betriebsinhaber hat betriebliche Erfordernisse nachgewiesen. -/
  betriebRechtfertigt : Bool := false
  /-- Abs 3c: Der Vergleich sozialer Gesichtspunkte ergibt für den Gekündigten größere Härte. -/
  sozialvergleichHaerter : Bool := false
  deriving DecidableEq, Repr

/-- Ausgang der Prüfung der Sozialwidrigkeit (§ 105 Abs 3 Z 2, 3c, 6). -/
inductive Sozial where
  | wartezeitNichtErfuellt
  | ausgeschlossenDurchZustimmung
  | keineWesentlicheBeeintraechtigung
  | gerechtfertigtDurchPerson
  | gerechtfertigtDurchBetrieb
  | sozialwidrig
  /-- Wartezeit erfüllt, keine Zustimmung des Betriebsrats, aber ob die Kündigung wesentliche Interessen beeinträchtigt, ist
      `offen` (AP 209c): Ob sie sozialwidrig ist, steht nicht fest. -/
  | wesentlicheInteressenOffen
  deriving DecidableEq, Repr

/-- § 105 Abs 3 Z 2 lit a und b, Abs 3c: Der Ausgang, **wenn** die Kündigung wesentliche Interessen beeinträchtigt:
    gerechtfertigt durch Umstände in der Person (lit a), gerechtfertigt durch betriebliche Erfordernisse (lit b; bei
    Widerspruch des Betriebsrats und größerer Härte nach Abs 3c nicht), sonst sozialwidrig. -/
def sozialBeiBeeintraechtigung (k : Kuendigung) : Sozial :=
  if k.personRechtfertigt then .gerechtfertigtDurchPerson
  else if k.betriebRechtfertigt && !(decide (k.brStellung = .widerspruch) && k.sozialvergleichHaerter)
  then .gerechtfertigtDurchBetrieb
  else .sozialwidrig

/-- § 105 Abs 3 Z 2, 3c und 6: Sozialwidrig ist die Kündigung, wenn der Arbeitnehmer mindestens
    sechs Monate im Betrieb ist, der Betriebsrat nicht zugestimmt hat, wesentliche Interessen
    beeinträchtigt sind und der Betriebsinhaber weder Umstände in der Person (lit a) noch betriebliche
    Erfordernisse (lit b) nachweist. Hat der Betriebsrat widersprochen und ergibt der Vergleich
    sozialer Gesichtspunkte größere Härte, rechtfertigen betriebliche Erfordernisse nicht (Abs 3c;
    hier nach dem Wortlaut so ausgelegt, dass die Härte die Rechtfertigung nach lit b beseitigt).
    Die Wartezeit und die Zustimmung des Betriebsrats gehen vor (feststehend schlägt offen); ist erst dann
    `wesentlicheInteressenBeeintraechtigt` offen, ist das Ergebnis `wesentlicheInteressenOffen`. -/
def sozial (k : Kuendigung) : Sozial :=
  if k.monateImBetrieb < 6 then .wartezeitNichtErfuellt
  else if k.brStellung = .zustimmung then .ausgeschlossenDurchZustimmung
  else match k.wesentlicheInteressenBeeintraechtigt with
    | .nein => .keineWesentlicheBeeintraechtigung
    | .ja => sozialBeiBeeintraechtigung k
    | .offen => .wesentlicheInteressenOffen

/-- § 105 Abs 3 Z 1 und Abs 5: Ein verpöntes Motiv führt zum Erfolg, wenn es glaubhaft gemacht ist
    (Parameter `motiv`) und nicht ein anderes Motiv wahrscheinlicher ist. -/
def motivErfolgreich (k : Kuendigung) : Option Motiv :=
  if k.anderesMotivWahrscheinlicher then none else k.motiv

/-- Ausgang der Anfechtung. `ohneErfolgImModell` heißt nicht, dass die Kündigung rechtmäßig ist,
    sondern nur, dass hier weder ein verpöntes Motiv noch Sozialwidrigkeit festgestellt ist. -/
inductive Ausgang where
  | unwirksamWegenMotiv (m : Motiv)
  | unwirksamWegenSozialwidrigkeit
  | ohneErfolgImModell (grund : Sozial)
  /-- Kein verpöntes Motiv steht fest, und ob die Kündigung sozialwidrig ist, hängt allein an der offenen Wertung
      `wesentlicheInteressenBeeintraechtigt` (AP 209c): mit `ja` wäre sie unwirksam, mit `nein` ohne Erfolg. -/
  | sozialwidrigkeitOffen
  deriving DecidableEq, Repr

/-- § 105 Abs 3 Z 2 und Abs 7: Der Ausgang, wenn kein verpöntes Motiv feststeht. Sozialwidrig heißt unwirksam; ist die
    Wertung der wesentlichen Interessen offen, ist der Ausgang `sozialwidrigkeitOffen`, außer es steht schon fest, dass die
    Kündigung gerechtfertigt wäre (`sozialBeiBeeintraechtigung` nicht sozialwidrig): dann ohne Erfolg, gleich wie die Wertung
    ausfällt. -/
def sozialAusgang (k : Kuendigung) : Ausgang :=
  match sozial k with
  | .sozialwidrig => .unwirksamWegenSozialwidrigkeit
  | .wesentlicheInteressenOffen =>
      if sozialBeiBeeintraechtigung k = .sozialwidrig then .sozialwidrigkeitOffen
      else .ohneErfolgImModell .wesentlicheInteressenOffen
  | g => .ohneErfolgImModell g

/-- § 105 Abs 3 und 7: Ausgang der Anfechtungsklage. Ein glaubhaft gemachtes verpöntes Motiv geht vor (Abs 3 Z 1, Abs 5);
    sonst gilt `sozialAusgang`. -/
def ausgang (k : Kuendigung) : Ausgang :=
  match motivErfolgreich k with
  | some m => .unwirksamWegenMotiv m
  | none => sozialAusgang k

/-- Wer ficht an: der Betriebsrat auf Verlangen des Arbeitnehmers oder der Arbeitnehmer selbst. -/
inductive Anfechtender where
  | betriebsrat
  | arbeitnehmer
  deriving DecidableEq, Repr

/-- § 105 Abs 4: Letzter Tag der Anfechtung, in Tagen ab Zugang der Kündigung (Tag 0).
    `verstaendigung` ist der Tag, an dem der Betriebsrat vom Ausspruch verständigt wurde. Betriebsrat:
    nur nach Widerspruch, eine Woche ab Verständigung. Arbeitnehmer nach Widerspruch: zwei Wochen
    nach Ablauf der Betriebsratsfrist (setzt das Verlangen an den Betriebsrat voraus, siehe
    `arbeitnehmerLetzterTag`); sonst zwei Wochen ab Zugang. `none` heißt: kein Recht. -/
def letzterTag (br : BrStellung) (wer : Anfechtender) (verstaendigung : Nat) : Option Nat :=
  match wer, br with
  | .betriebsrat, .widerspruch => some (verstaendigung + 7)
  | .betriebsrat, _ => none
  | .arbeitnehmer, .widerspruch => some (verstaendigung + 7 + 14)
  | .arbeitnehmer, _ => some 14

/-- Ist die Anfechtung am Tag `tag` (ab Zugang) noch rechtzeitig? -/
def rechtzeitig (br : BrStellung) (wer : Anfechtender) (verstaendigung tag : Nat) : Bool :=
  match letzterTag br wer verstaendigung with
  | some e => decide (tag ≤ e)
  | none => false

/-- § 105 Abs 4 Satz 2 mit RS0133000: Letzter Tag, an dem der Arbeitnehmer selbst anfechten kann.
    Nach Widerspruch des Betriebsrats nur, wenn er den Betriebsrat zur Anfechtung verlangt hat
    (zwei Wochen nach Ablauf der Betriebsratsfrist); sonst `none`. Ohne Widerspruch zwei Wochen ab
    Zugang. -/
def arbeitnehmerLetzterTag (br : BrStellung) (verlangtVonBetriebsrat : Bool) (verstaendigung : Nat) :
    Option Nat :=
  match br with
  | .widerspruch => if verlangtVonBetriebsrat then some (verstaendigung + 7 + 14) else none
  | _ => some 14

/-- § 107: Betrieb ohne Betriebsrat, obwohl einer zu errichten wäre: Der Arbeitnehmer ficht binnen
    zwei Wochen nach Zugang selbst an (Tage ab Zugang). -/
def letzterTagOhneBetriebsrat : Nat := 14

/-- § 105 Abs 2 Satz 2: Eine Kündigung ist wirksam ausgesprochen, wenn die Wochenfrist ab
    Verständigung abgelaufen ist oder der Betriebsrat schon Stellung genommen hat. -/
def kuendigungAusgesprochenWirksam (tagKuendigung verstaendigung : Nat)
    (stellungnahmeAbgegeben : Bool) : Bool :=
  decide (verstaendigung + 7 < tagKuendigung) || stellungnahmeAbgegeben

/-- Beispiele: jeder Ausgang der Sozialprüfung und der Anfechtung, und die Fristen. -/
example :
    sozial { monateImBetrieb := 5, brStellung := .keineStellungnahme } = .wartezeitNichtErfuellt ∧
    sozial { monateImBetrieb := 72, brStellung := .zustimmung, wesentlicheInteressenBeeintraechtigt := .ja }
      = .ausgeschlossenDurchZustimmung ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch, wesentlicheInteressenBeeintraechtigt := .nein }
      = .keineWesentlicheBeeintraechtigung ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch,
             wesentlicheInteressenBeeintraechtigt := .ja, personRechtfertigt := true }
      = .gerechtfertigtDurchPerson ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch,
             wesentlicheInteressenBeeintraechtigt := .ja, betriebRechtfertigt := true }
      = .gerechtfertigtDurchBetrieb ∧
    sozial { monateImBetrieb := 72, brStellung := .widerspruch,
             wesentlicheInteressenBeeintraechtigt := .ja, betriebRechtfertigt := true,
             sozialvergleichHaerter := true } = .sozialwidrig ∧
    sozial { monateImBetrieb := 72, brStellung := .keineStellungnahme,
             wesentlicheInteressenBeeintraechtigt := .ja } = .sozialwidrig ∧
    ausgang { monateImBetrieb := 72, brStellung := .zustimmung,
              motiv := some .gewerkschaftTaetigkeit } = .unwirksamWegenMotiv .gewerkschaftTaetigkeit ∧
    ausgang { monateImBetrieb := 72, brStellung := .zustimmung,
              motiv := some .gewerkschaftTaetigkeit, anderesMotivWahrscheinlicher := true }
      = .ohneErfolgImModell .ausgeschlossenDurchZustimmung ∧
    ausgang { monateImBetrieb := 72, brStellung := .keineStellungnahme,
              wesentlicheInteressenBeeintraechtigt := .ja } = .unwirksamWegenSozialwidrigkeit ∧
    letzterTag .widerspruch .betriebsrat 0 = some 7 ∧
    letzterTag .widerspruch .arbeitnehmer 0 = some 21 ∧
    letzterTag .keineStellungnahme .arbeitnehmer 0 = some 14 ∧
    letzterTag .zustimmung .betriebsrat 0 = none ∧
    rechtzeitig .keineStellungnahme .arbeitnehmer 0 14 = true ∧
    rechtzeitig .keineStellungnahme .arbeitnehmer 0 15 = false ∧
    rechtzeitig .widerspruch .arbeitnehmer 0 21 = true ∧
    kuendigungAusgesprochenWirksam 5 0 false = false ∧
    kuendigungAusgesprochenWirksam 5 0 true = true ∧
    kuendigungAusgesprochenWirksam 8 0 false = true := by
  decide

/-- Befund (§ 105 Abs 6): Hat der Betriebsrat ausdrücklich zugestimmt, ist die Kündigung nie wegen
    Sozialwidrigkeit unwirksam. -/
theorem zustimmung_schliesst_sozialwidrigkeit_aus (k : Kuendigung) (h : k.brStellung = .zustimmung) :
    ausgang k ≠ .unwirksamWegenSozialwidrigkeit := by
  unfold ausgang
  have hs : sozial k = .wartezeitNichtErfuellt ∨ sozial k = .ausgeschlossenDurchZustimmung := by
    by_cases h1 : k.monateImBetrieb < 6 <;> simp [sozial, h1, h]
  cases hm : motivErfolgreich k with
  | some m => simp
  | none => rcases hs with hs | hs <;> simp [sozialAusgang, hs]

/-- Befund (§ 105 Abs 3 Z 1): Ein glaubhaft gemachtes, nicht überwogenes verpöntes Motiv führt bei
    jeder Haltung des Betriebsrats und unabhängig von der Dauer zum Erfolg. -/
theorem motiv_unabhaengig_vom_betriebsrat (k : Kuendigung) (m : Motiv) (hm : k.motiv = some m)
    (h : k.anderesMotivWahrscheinlicher = false) : ausgang k = .unwirksamWegenMotiv m := by
  simp [ausgang, motivErfolgreich, hm, h]

/-- Befund (§ 105 Abs 3 Z 2): Wer weniger als sechs Monate im Betrieb ist, kann nicht wegen
    Sozialwidrigkeit anfechten. -/
theorem wartezeit_sechs_monate (k : Kuendigung) (h : k.monateImBetrieb < 6) :
    ausgang k ≠ .unwirksamWegenSozialwidrigkeit := by
  unfold ausgang
  have hs : sozial k = .wartezeitNichtErfuellt := by simp [sozial, h]
  cases hm : motivErfolgreich k with
  | some m => simp
  | none => simp [sozialAusgang, hs]

/-- Befund (§ 105 Abs 4 Satz 4): Hat der Betriebsrat nicht widersprochen, ist der Sozialvergleich für
    das Ergebnis ohne Bedeutung. -/
theorem sozialvergleich_nur_nach_widerspruch (k : Kuendigung) (b : Bool)
    (h : k.brStellung ≠ .widerspruch) :
    sozial { k with sozialvergleichHaerter := b } = sozial k := by
  simp [sozial, sozialBeiBeeintraechtigung, h]

/-- Befund (§ 105 Abs 4): Ohne Widerspruch (Schweigen oder Zustimmung) hat der Arbeitnehmer zwei
    Wochen ab Zugang. -/
theorem frist_ohne_widerspruch_zwei_wochen (br : BrStellung) (h : br ≠ .widerspruch) (v : Nat) :
    letzterTag br .arbeitnehmer v = some 14 := by
  cases br <;> simp_all [letzterTag]

/-- Befund (§ 105 Abs 4): Die Frist des Arbeitnehmers läuft nach einem Widerspruch nie kürzer als
    ohne Widerspruch; bei Verständigung am Tag des Zugangs sind es 21 gegen 14 Tage. -/
theorem frist_mit_widerspruch_laenger (v : Nat) :
    ∃ e, letzterTag .widerspruch .arbeitnehmer v = some e ∧ 14 ≤ e := by
  exact ⟨v + 7 + 14, rfl, by omega⟩

/-- RS0133000: Nach Widerspruch ohne Verlangen hat der Arbeitnehmer kein Anfechtungsrecht. -/
theorem ohne_verlangen_kein_recht (v : Nat) :
    arbeitnehmerLetzterTag .widerspruch false v = none := rfl

/-- Mit Verlangen gilt die Frist von `letzterTag`. -/
theorem mit_verlangen_wie_letzterTag (br : BrStellung) (v : Nat) :
    arbeitnehmerLetzterTag br true v = letzterTag br .arbeitnehmer v := by
  cases br <;> simp [arbeitnehmerLetzterTag, letzterTag]

/-- Befund (§ 105 Abs 2 Satz 2): Eine Kündigung innerhalb der Wochenfrist ist unwirksam, wenn der
    Betriebsrat noch nicht Stellung genommen hat. -/
theorem kuendigung_vor_ablauf_unwirksam (t v : Nat) (h : t ≤ v + 7) :
    kuendigungAusgesprochenWirksam t v false = false := by
  simp [kuendigungAusgesprochenWirksam]
  omega

/-! ## Offene Wertung der wesentlichen Interessen: Verhaltenserhalt, Monotonie, Exaktheit (AP 209c) -/

/-- Hilfssatz: `sozial` bei nicht erfüllter Wartezeit. -/
theorem sozial_wartezeit (k : Kuendigung) (h : k.monateImBetrieb < 6) : sozial k = .wartezeitNichtErfuellt := by
  simp [sozial, h]

/-- Hilfssatz: `sozial` bei Zustimmung des Betriebsrats. -/
theorem sozial_zustimmung (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : k.brStellung = .zustimmung) :
    sozial k = .ausgeschlossenDurchZustimmung := by
  simp [sozial, h1, h2]

/-- Hilfssatz: `sozial` bei verneinter Wertung. -/
theorem sozial_nein (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .nein) : sozial k = .keineWesentlicheBeeintraechtigung := by
  simp [sozial, h1, h2, hw]

/-- Hilfssatz: `sozial` bei bejahter Wertung. -/
theorem sozial_ja (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .ja) : sozial k = sozialBeiBeeintraechtigung k := by
  simp [sozial, h1, h2, hw]

/-- Hilfssatz: `sozial` bei offener Wertung. -/
theorem sozial_offen (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .offen) : sozial k = .wesentlicheInteressenOffen := by
  simp [sozial, h1, h2, hw]

/-- **Satz (Verhalten wie bisher, `sozial`):** Ist die Wertung der wesentlichen Interessen entschieden (`ja` oder `nein`),
    rechnet `sozial` wie die frühere Bool-Fassung (`wesentlicheInteressenBeeintraechtigt : Bool`, `ja` als `true`). -/
theorem sozial_wie_bisher (k : Kuendigung) (h : k.wesentlicheInteressenBeeintraechtigt ≠ .offen) :
    sozial k =
      if k.monateImBetrieb < 6 then .wartezeitNichtErfuellt
      else if k.brStellung = .zustimmung then .ausgeschlossenDurchZustimmung
      else if !decide (k.wesentlicheInteressenBeeintraechtigt = .ja) then .keineWesentlicheBeeintraechtigung
      else if k.personRechtfertigt then .gerechtfertigtDurchPerson
      else if k.betriebRechtfertigt && !(decide (k.brStellung = .widerspruch) && k.sozialvergleichHaerter)
      then .gerechtfertigtDurchBetrieb
      else .sozialwidrig := by
  unfold sozial sozialBeiBeeintraechtigung
  by_cases h1 : k.monateImBetrieb < 6
  · simp [h1]
  by_cases h2 : k.brStellung = .zustimmung
  · simp [h1, h2]
  cases hw : k.wesentlicheInteressenBeeintraechtigt <;> simp_all

/-- Hilfssatz: Die Prüfung bei Beeinträchtigung ist nie `keineWesentlicheBeeintraechtigung` und nie
    `wesentlicheInteressenOffen`. -/
theorem sozialBeiBeeintraechtigung_ne (k : Kuendigung) :
    sozialBeiBeeintraechtigung k ≠ .keineWesentlicheBeeintraechtigung ∧
      sozialBeiBeeintraechtigung k ≠ .wesentlicheInteressenOffen := by
  unfold sozialBeiBeeintraechtigung
  split <;> (try split) <;> simp

/-- Hilfssatz: `sozialBeiBeeintraechtigung` hängt nicht von der Wertung der wesentlichen Interessen ab. -/
theorem sozialBeiBeeintraechtigung_update (k : Kuendigung) (u : Grundlagen.Wertung.Wertung) :
    sozialBeiBeeintraechtigung { k with wesentlicheInteressenBeeintraechtigt := u } = sozialBeiBeeintraechtigung k := rfl

/-- Hilfssatz: `motivErfolgreich` hängt nicht von der Wertung der wesentlichen Interessen ab. -/
theorem motivErfolgreich_update (k : Kuendigung) (u : Grundlagen.Wertung.Wertung) :
    motivErfolgreich { k with wesentlicheInteressenBeeintraechtigt := u } = motivErfolgreich k := rfl

/-- Hilfssatz: Bei entschiedener Wertung ist `sozial` nie `wesentlicheInteressenOffen`. -/
theorem sozial_ne_offen (k : Kuendigung) (h : k.wesentlicheInteressenBeeintraechtigt ≠ .offen) :
    sozial k ≠ .wesentlicheInteressenOffen := by
  by_cases h1 : k.monateImBetrieb < 6
  · rw [sozial_wartezeit k h1]; simp
  by_cases h2 : k.brStellung = .zustimmung
  · rw [sozial_zustimmung k h1 h2]; simp
  cases hw : k.wesentlicheInteressenBeeintraechtigt with
  | nein => rw [sozial_nein k h1 h2 hw]; simp
  | ja => rw [sozial_ja k h1 h2 hw]; exact (sozialBeiBeeintraechtigung_ne k).2
  | offen => exact absurd hw h

/-- **Satz (Verhalten wie bisher, `ausgang`):** Ist die Wertung der wesentlichen Interessen entschieden, rechnet `ausgang`
    wie die frühere Fassung: Motiv, sonst `sozialwidrig` ist unwirksam, alles andere ist ohne Erfolg (mit dem Grund
    `sozial k`). -/
theorem ausgang_wie_bisher (k : Kuendigung) (h : k.wesentlicheInteressenBeeintraechtigt ≠ .offen) :
    ausgang k =
      match motivErfolgreich k with
      | some m => .unwirksamWegenMotiv m
      | none => if sozial k = .sozialwidrig then .unwirksamWegenSozialwidrigkeit
                else .ohneErfolgImModell (sozial k) := by
  have hn := sozial_ne_offen k h
  unfold ausgang
  cases hm : motivErfolgreich k with
  | some m => rfl
  | none =>
    unfold sozialAusgang
    cases hs : sozial k <;> simp_all

/-- Die Kündigung als Eingabe: `k'` verfeinert `k`, wenn es sich nur in der Wertung der wesentlichen Interessen unterscheidet
    und diese verfeinert; entschieden heißt: die Wertung ist nicht `offen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Kuendigung :=
  ⟨fun k k' => ∃ u, k' = { k with wesentlicheInteressenBeeintraechtigt := u } ∧
      Grundlagen.Wertung.Wertung.Verfeinert k.wesentlicheInteressenBeeintraechtigt u,
   fun k => k.wesentlicheInteressenBeeintraechtigt ≠ .offen⟩

/-- `Sozial` als flacher Ergebnistyp mit dem Offen-Ausgang `Sozial.wesentlicheInteressenOffen`. -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Sozial :=
  Grundlagen.WertungSchnittstelle.Verfeinerbar.flach Sozial.wesentlicheInteressenOffen

/-- Zwei Ausgänge sind gleich bis auf den Grund einer Erfolglosigkeit: gleicher Konstruktor, bei `unwirksamWegenMotiv`
    gleiches Motiv, bei `ohneErfolgImModell` beliebiger Grund. -/
def Ausgang.GleichBisAufGrund : Ausgang → Ausgang → Prop
  | .unwirksamWegenMotiv m, .unwirksamWegenMotiv m' => m = m'
  | .unwirksamWegenSozialwidrigkeit, .unwirksamWegenSozialwidrigkeit => True
  | .ohneErfolgImModell _, .ohneErfolgImModell _ => True
  | .sozialwidrigkeitOffen, .sozialwidrigkeitOffen => True
  | _, _ => False

/-- **Satz:** `Ausgang.GleichBisAufGrund` ist reflexiv. -/
theorem Ausgang.gleichBisAufGrund_refl (a : Ausgang) : a.GleichBisAufGrund a := by
  cases a <;> simp [Ausgang.GleichBisAufGrund]

/-- Der Ausgang: offen ist `sozialwidrigkeitOffen`; ein offener Ausgang wird durch jeden verfeinert, ein entschiedener nur
    durch einen gleichen bis auf den Grund einer Erfolglosigkeit (`Ausgang.GleichBisAufGrund`): Steht fest, dass die
    Kündigung gerechtfertigt wäre, ändert die Entscheidung der Wertung nur den Grund (`wesentlicheInteressenOffen`,
    `keineWesentlicheBeeintraechtigung`, `gerechtfertigtDurchPerson`, `gerechtfertigtDurchBetrieb`). -/
instance : Grundlagen.WertungSchnittstelle.Verfeinerbar Ausgang :=
  ⟨fun a b => a = .sozialwidrigkeitOffen ∨ a.GleichBisAufGrund b, fun a => a ≠ .sozialwidrigkeitOffen⟩

/-- **Satz (Monotonie, `sozial`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich das Ergebnis. -/
theorem sozial_monoton : Grundlagen.WertungSchnittstelle.Monoton sozial := by
  rintro k _ ⟨u, rfl, hu⟩
  show sozial k = .wesentlicheInteressenOffen ∨
    sozial k = sozial { k with wesentlicheInteressenBeeintraechtigt := u }
  unfold sozial
  by_cases h1 : k.monateImBetrieb < 6
  · right; simp [h1]
  by_cases h2 : k.brStellung = .zustimmung
  · right; simp [h1, h2]
  cases hw : k.wesentlicheInteressenBeeintraechtigt with
  | offen => left; simp [h1, h2]
  | ja =>
    have hu' : u = .ja := (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by rw [hw] at hu; exact hu) (by decide)).symm
    subst hu'
    right; simp [h1, h2, sozialBeiBeeintraechtigung_update]
  | nein =>
    have hu' : u = .nein := (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by rw [hw] at hu; exact hu) (by decide)).symm
    subst hu'
    right; simp [h1, h2]

/-- **Satz (Exaktheit, `sozial`, Schnittstelle):** Ist `sozial` offen, gibt es zwei Verfeinerungen der Wertung mit
    entschiedenen, verschiedenen Ergebnissen: `ja` ergibt `sozialBeiBeeintraechtigung`, `nein`
    `keineWesentlicheBeeintraechtigung`. Die Wertung kommt genau einmal vor (read-once). -/
theorem sozial_exakt : Grundlagen.WertungSchnittstelle.Exakt sozial := by
  intro k ho
  have ho' : sozial k = .wesentlicheInteressenOffen := Decidable.of_not_not ho
  have h1 : ¬ k.monateImBetrieb < 6 := by intro h; simp [sozial, h] at ho'
  have h2 : ¬ k.brStellung = .zustimmung := by intro h; simp [sozial, h1, h] at ho'
  have hw : k.wesentlicheInteressenBeeintraechtigt = .offen := by
    cases hx : k.wesentlicheInteressenBeeintraechtigt <;> simp [sozial, h1, h2, hx] at ho'
    · exact absurd ho' (sozialBeiBeeintraechtigung_ne k).2
    · rfl
  have e1 : sozial { k with wesentlicheInteressenBeeintraechtigt := .ja } = sozialBeiBeeintraechtigung k := by
    simp [sozial, h1, h2, sozialBeiBeeintraechtigung]
  have e2 : sozial { k with wesentlicheInteressenBeeintraechtigt := .nein } = .keineWesentlicheBeeintraechtigung := by
    simp [sozial, h1, h2]
  refine ⟨{ k with wesentlicheInteressenBeeintraechtigt := .ja }, { k with wesentlicheInteressenBeeintraechtigt := .nein },
    ⟨.ja, rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩,
    ⟨.nein, rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩, ?_, ?_, ?_⟩
  · show sozial { k with wesentlicheInteressenBeeintraechtigt := .ja } ≠ .wesentlicheInteressenOffen
    rw [e1]; exact (sozialBeiBeeintraechtigung_ne k).2
  · show sozial { k with wesentlicheInteressenBeeintraechtigt := .nein } ≠ .wesentlicheInteressenOffen
    rw [e2]; simp
  · show ¬ (sozial { k with wesentlicheInteressenBeeintraechtigt := .ja } = .wesentlicheInteressenOffen ∨
      sozial { k with wesentlicheInteressenBeeintraechtigt := .ja } =
        sozial { k with wesentlicheInteressenBeeintraechtigt := .nein })
    rw [e1, e2]
    intro h
    rcases h with h | h
    · exact (sozialBeiBeeintraechtigung_ne k).2 h
    · exact (sozialBeiBeeintraechtigung_ne k).1 h

/-- **Satz (Monotonie und Exaktheit, `sozial`, Schnittstelle).** -/
theorem sozial_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton sozial ∧ Grundlagen.WertungSchnittstelle.Exakt sozial :=
  ⟨sozial_monoton, sozial_exakt⟩

/-- Beispiele zu `Ausgang.GleichBisAufGrund` (Nicht-Leerheit): gleiche Konstruktoren sind gleich bis auf den Grund,
    verschiedene nicht. -/
example : (Ausgang.ohneErfolgImModell .gerechtfertigtDurchPerson).GleichBisAufGrund
      (.ohneErfolgImModell .keineWesentlicheBeeintraechtigung) ∧
    ¬ (Ausgang.unwirksamWegenSozialwidrigkeit).GleichBisAufGrund (.ohneErfolgImModell .sozialwidrig) :=
  ⟨trivial, fun h => h⟩

/-- Hilfssatz: Bei bejahter Wertung ist der Ausgang `unwirksamWegenSozialwidrigkeit`, wenn die Prüfung bei Beeinträchtigung
    sozialwidrig ist, sonst ohne Erfolg mit diesem Grund. -/
theorem sozialAusgang_ja (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .ja) :
    sozialAusgang k = if sozialBeiBeeintraechtigung k = .sozialwidrig then .unwirksamWegenSozialwidrigkeit
      else .ohneErfolgImModell (sozialBeiBeeintraechtigung k) := by
  unfold sozialAusgang
  rw [sozial_ja k h1 h2 hw]
  have hne := sozialBeiBeeintraechtigung_ne k
  cases hs : sozialBeiBeeintraechtigung k <;> simp_all

/-- Hilfssatz: Bei offener Wertung ist der Ausgang `sozialwidrigkeitOffen`, wenn die Prüfung bei Beeinträchtigung
    sozialwidrig ist, sonst ohne Erfolg mit dem Grund `wesentlicheInteressenOffen`. -/
theorem sozialAusgang_offen (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .offen) :
    sozialAusgang k = if sozialBeiBeeintraechtigung k = .sozialwidrig then .sozialwidrigkeitOffen
      else .ohneErfolgImModell .wesentlicheInteressenOffen := by
  unfold sozialAusgang
  rw [sozial_offen k h1 h2 hw]

/-- Hilfssatz: Bei verneinter Wertung ist der Ausgang ohne Erfolg (`keineWesentlicheBeeintraechtigung`). -/
theorem sozialAusgang_nein (k : Kuendigung) (h1 : ¬ k.monateImBetrieb < 6) (h2 : ¬ k.brStellung = .zustimmung)
    (hw : k.wesentlicheInteressenBeeintraechtigt = .nein) :
    sozialAusgang k = .ohneErfolgImModell .keineWesentlicheBeeintraechtigung := by
  unfold sozialAusgang
  rw [sozial_nein k h1 h2 hw]

/-- Hilfssatz: Ist die Wartezeit nicht erfüllt oder stimmt der Betriebsrat zu, ist der Ausgang ohne Erfolg. -/
theorem sozialAusgang_vorrang (k : Kuendigung) (h : k.monateImBetrieb < 6 ∨ k.brStellung = .zustimmung) :
    ∃ g, sozialAusgang k = .ohneErfolgImModell g := by
  unfold sozialAusgang
  by_cases h1 : k.monateImBetrieb < 6
  · rw [sozial_wartezeit k h1]; exact ⟨_, rfl⟩
  · rw [sozial_zustimmung k h1 (h.resolve_left h1)]; exact ⟨_, rfl⟩

/-- Hilfssatz: Steht ein verpöntes Motiv fest, ist der Ausgang `unwirksamWegenMotiv`. -/
theorem ausgang_some (k : Kuendigung) (m : Motiv) (hm : motivErfolgreich k = some m) :
    ausgang k = .unwirksamWegenMotiv m := by
  unfold ausgang; rw [hm]

/-- Hilfssatz: Steht kein verpöntes Motiv fest, gilt `sozialAusgang`. -/
theorem ausgang_none (k : Kuendigung) (hm : motivErfolgreich k = none) : ausgang k = sozialAusgang k := by
  unfold ausgang; rw [hm]

/-- **Satz (Monotonie, `ausgang`, Schnittstelle):** Entscheidet man die Wertung, verfeinert sich der Ausgang: ein offener
    Ausgang darf sich entscheiden, ein entschiedener bleibt gleich bis auf den Grund einer Erfolglosigkeit. -/
theorem ausgang_monoton : Grundlagen.WertungSchnittstelle.Monoton ausgang := by
  rintro k _ ⟨u, rfl, hu⟩
  show ausgang k = .sozialwidrigkeitOffen ∨
    (ausgang k).GleichBisAufGrund (ausgang { k with wesentlicheInteressenBeeintraechtigt := u })
  cases hm : motivErfolgreich k with
  | some m =>
    rw [ausgang_some k m hm, ausgang_some { k with wesentlicheInteressenBeeintraechtigt := u } m hm]
    exact Or.inr rfl
  | none =>
    rw [ausgang_none k hm, ausgang_none { k with wesentlicheInteressenBeeintraechtigt := u } hm]
    by_cases h1 : k.monateImBetrieb < 6
    · obtain ⟨g, hg⟩ := sozialAusgang_vorrang k (Or.inl h1)
      obtain ⟨g', hg'⟩ := sozialAusgang_vorrang { k with wesentlicheInteressenBeeintraechtigt := u } (Or.inl h1)
      right; rw [hg, hg']; trivial
    by_cases h2 : k.brStellung = .zustimmung
    · obtain ⟨g, hg⟩ := sozialAusgang_vorrang k (Or.inr h2)
      obtain ⟨g', hg'⟩ := sozialAusgang_vorrang { k with wesentlicheInteressenBeeintraechtigt := u } (Or.inr h2)
      right; rw [hg, hg']; trivial
    cases hw : k.wesentlicheInteressenBeeintraechtigt with
    | nein =>
      have hu' : u = .nein :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by rw [hw] at hu; exact hu) (by decide)).symm
      subst hu'
      right
      rw [sozialAusgang_nein k h1 h2 hw,
        sozialAusgang_nein { k with wesentlicheInteressenBeeintraechtigt := .nein } h1 h2 rfl]
      trivial
    | ja =>
      have hu' : u = .ja :=
        (Grundlagen.Wertung.Wertung.gleich_wenn_bestimmt (by rw [hw] at hu; exact hu) (by decide)).symm
      subst hu'
      right
      show (sozialAusgang k).GleichBisAufGrund (sozialAusgang { k with wesentlicheInteressenBeeintraechtigt := .ja })
      rw [sozialAusgang_ja k h1 h2 hw, sozialAusgang_ja { k with wesentlicheInteressenBeeintraechtigt := .ja } h1 h2 rfl,
        sozialBeiBeeintraechtigung_update k .ja]
      exact Ausgang.gleichBisAufGrund_refl _
    | offen =>
      by_cases hb : sozialBeiBeeintraechtigung k = .sozialwidrig
      · left; rw [sozialAusgang_offen k h1 h2 hw]; simp only [hb, ↓reduceIte]
      · right
        rw [sozialAusgang_offen k h1 h2 hw]; simp only [hb, ↓reduceIte]
        cases u with
        | ja =>
          rw [sozialAusgang_ja { k with wesentlicheInteressenBeeintraechtigt := .ja } h1 h2 rfl,
            sozialBeiBeeintraechtigung_update k .ja]; simp only [hb, ↓reduceIte]; trivial
        | nein =>
          rw [sozialAusgang_nein { k with wesentlicheInteressenBeeintraechtigt := .nein } h1 h2 rfl]; trivial
        | offen =>
          rw [sozialAusgang_offen { k with wesentlicheInteressenBeeintraechtigt := .offen } h1 h2 rfl,
            sozialBeiBeeintraechtigung_update k .offen]; simp only [hb, ↓reduceIte]; trivial

/-- **Satz (Exaktheit, `ausgang`, Schnittstelle):** Ist der Ausgang `sozialwidrigkeitOffen`, gibt es zwei Verfeinerungen der
    Wertung mit entschiedenen, verschiedenen Ausgängen: `ja` ergibt `unwirksamWegenSozialwidrigkeit`, `nein` ist ohne
    Erfolg (`ohneErfolgImModell`). -/
theorem ausgang_exakt : Grundlagen.WertungSchnittstelle.Exakt ausgang := by
  intro k ho
  have ho' : ausgang k = .sozialwidrigkeitOffen := Decidable.of_not_not ho
  have hm : motivErfolgreich k = none := by
    cases hmo : motivErfolgreich k with
    | none => rfl
    | some m => rw [ausgang_some k m hmo] at ho'; cases ho'
  have ho2 : sozialAusgang k = .sozialwidrigkeitOffen := by
    rw [ausgang_none k hm] at ho'; exact ho'
  have h1 : ¬ k.monateImBetrieb < 6 := fun h => by
    obtain ⟨g, hg⟩ := sozialAusgang_vorrang k (Or.inl h); rw [hg] at ho2; cases ho2
  have h2 : ¬ k.brStellung = .zustimmung := fun h => by
    obtain ⟨g, hg⟩ := sozialAusgang_vorrang k (Or.inr h); rw [hg] at ho2; cases ho2
  have hw : k.wesentlicheInteressenBeeintraechtigt = .offen := by
    cases hx : k.wesentlicheInteressenBeeintraechtigt with
    | offen => rfl
    | nein => rw [sozialAusgang_nein k h1 h2 hx] at ho2; cases ho2
    | ja =>
      rw [sozialAusgang_ja k h1 h2 hx] at ho2
      split at ho2 <;> cases ho2
  have hb : sozialBeiBeeintraechtigung k = .sozialwidrig := by
    refine Decidable.byContradiction fun hb => ?_
    rw [sozialAusgang_offen k h1 h2 hw] at ho2
    simp only [hb, ↓reduceIte] at ho2
    cases ho2
  have a1 : ausgang { k with wesentlicheInteressenBeeintraechtigt := .ja } = .unwirksamWegenSozialwidrigkeit := by
    rw [ausgang_none { k with wesentlicheInteressenBeeintraechtigt := .ja } hm]
    rw [sozialAusgang_ja { k with wesentlicheInteressenBeeintraechtigt := .ja } h1 h2 rfl,
      sozialBeiBeeintraechtigung_update k .ja]
    simp only [hb, ↓reduceIte]
  have a2 : ausgang { k with wesentlicheInteressenBeeintraechtigt := .nein } =
      .ohneErfolgImModell .keineWesentlicheBeeintraechtigung := by
    rw [ausgang_none { k with wesentlicheInteressenBeeintraechtigt := .nein } hm]
    rw [sozialAusgang_nein { k with wesentlicheInteressenBeeintraechtigt := .nein } h1 h2 rfl]
  refine ⟨{ k with wesentlicheInteressenBeeintraechtigt := .ja }, { k with wesentlicheInteressenBeeintraechtigt := .nein },
    ⟨.ja, rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩,
    ⟨.nein, rfl, hw ▸ Grundlagen.Wertung.Wertung.offen_verfeinert _⟩, ?_, ?_, ?_⟩
  · show ausgang { k with wesentlicheInteressenBeeintraechtigt := .ja } ≠ .sozialwidrigkeitOffen
    rw [a1]; simp
  · show ausgang { k with wesentlicheInteressenBeeintraechtigt := .nein } ≠ .sozialwidrigkeitOffen
    rw [a2]; simp
  · show ¬ (ausgang { k with wesentlicheInteressenBeeintraechtigt := .ja } = .sozialwidrigkeitOffen ∨
      (ausgang { k with wesentlicheInteressenBeeintraechtigt := .ja }).GleichBisAufGrund
        (ausgang { k with wesentlicheInteressenBeeintraechtigt := .nein }))
    rw [a1, a2]
    intro h
    rcases h with h | h
    · cases h
    · exact h

/-- **Satz (Monotonie und Exaktheit, `ausgang`, Schnittstelle).** -/
theorem ausgang_monoton_exakt :
    Grundlagen.WertungSchnittstelle.Monoton ausgang ∧ Grundlagen.WertungSchnittstelle.Exakt ausgang :=
  ⟨ausgang_monoton, ausgang_exakt⟩

/-- **Beispiel (offene Wertung, AP 209c):** Ohne Angabe der Wertung (Voreinstellung `offen`) ist bei einem Arbeitnehmer mit
    72 Monaten im Betrieb und ohne Zustimmung des Betriebsrats die Sozialwidrigkeit offen (`wesentlicheInteressenOffen`,
    `sozialwidrigkeitOffen`); mit `ja` ist die Kündigung unwirksam, mit `nein` ohne Erfolg. Was feststeht, schlägt die offene
    Wertung: Wartezeit nicht erfüllt, Zustimmung des Betriebsrats, ein glaubhaft gemachtes verpöntes Motiv und eine feststehende
    Rechtfertigung durch den Betrieb (ohne Härtevergleich) entscheiden auch bei offener Wertung; mit Härtevergleich nach
    Abs 3c bleibt es offen. -/
theorem wesentliche_interessen_offen_beispiele :
    let k : Kuendigung := { monateImBetrieb := 72, brStellung := .keineStellungnahme }
    k.wesentlicheInteressenBeeintraechtigt = .offen ∧
    sozial k = .wesentlicheInteressenOffen ∧ ausgang k = .sozialwidrigkeitOffen ∧
    ausgang { k with wesentlicheInteressenBeeintraechtigt := .ja } = .unwirksamWegenSozialwidrigkeit ∧
    ausgang { k with wesentlicheInteressenBeeintraechtigt := .nein } =
      .ohneErfolgImModell .keineWesentlicheBeeintraechtigung ∧
    sozial { k with monateImBetrieb := 5 } = .wartezeitNichtErfuellt ∧
    sozial { k with brStellung := .zustimmung } = .ausgeschlossenDurchZustimmung ∧
    ausgang { k with motiv := some .gewerkschaftTaetigkeit } = .unwirksamWegenMotiv .gewerkschaftTaetigkeit ∧
    ausgang { k with betriebRechtfertigt := true } = .ohneErfolgImModell .wesentlicheInteressenOffen ∧
    ausgang { k with personRechtfertigt := true } = .ohneErfolgImModell .wesentlicheInteressenOffen ∧
    ausgang { k with betriebRechtfertigt := true, brStellung := .widerspruch, sozialvergleichHaerter := true } =
      .sozialwidrigkeitOffen := by
  decide

end AustrianLawLean.ArbVG.Kuendigungsanfechtung
