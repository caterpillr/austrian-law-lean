import AustrianLawLean.StrassentunnelSG.Geltung
import AustrianLawLean.Grundlagen.GrundverkehrFrist

/-!
# Straßentunnel-Sicherheitsgesetz: Änderungen vor und nach der Inbetriebnahme (§§ 7a, 10)

Fassung: RIS, Straßentunnel-Sicherheitsgesetz (Gesetzesnummer 20004722), geltende Fassung am 30. Dezember 2026:
§ 7a `NOR40125586`, § 10 `NOR40125581`, beide seit 31. Dezember 2010. CC BY 4.0.

Zitate:
* **§ 7a Abs 3:** „Wenn die Voraussetzungen für eine Anzeige nicht gegeben sind, hat die Tunnel-Verwaltungsbehörde die
  Durchführung der Änderungen oder Abweichungen binnen acht Wochen zu untersagen oder ein Genehmigungsverfahren
  einzuleiten.“
* **§ 7a Abs 5:** „Angezeigte Änderungen oder Abweichungen dürfen nach Einlangen der Anzeige bei der Behörde vorgenommen
  werden, wenn dies aus Gründen der Gefahr im Verzug erforderlich ist. Andere angezeigte Änderungen oder Abweichungen,
  für die ein Genehmigungsverfahren nicht eingeleitet wurde und die nicht untersagt wurden, dürfen nach Verstreichen von
  acht Wochen oder, falls dieser Zeitpunkt früher liegt, nach Einlangen der Nichtuntersagung beim Tunnel-Manager
  vorgenommen werden.“ § 10 Abs 4 gleich lautend.
* **§ 7a Abs 7:** „Die Abs. 1 bis 6 sind auf Vorhaben, für die eine Umweltverträglichkeitsprüfung gemäß dem
  Umweltverträglichkeitsprüfungsgesetz 2000 durchgeführt worden ist, nicht anzuwenden.“
* **§ 10 Abs 1:** wesentliche Änderungen, „die Bestandteile der Tunnel-Sicherheitsdokumentation erheblich beeinflussen
  könnten“: „sind Verfahren gemäß § 7 und § 8 durchzuführen“.

Lesarten:
* **Acht Wochen:** Ende am gleichen Wochentag acht Wochen nach dem Einlangen (§ 32 Abs 2 AVG). Fällt es auf einen
  Samstag, Sonntag, Feiertag, Karfreitag oder 24. Dezember, ist offen, ob § 33 Abs 2 AVG die Entscheidungsfrist der
  Behörde verschiebt; das Modell rechnet beide Enden (`Grundlagen.GrundverkehrFrist.endeMitOderOhne`) und gibt
  dazwischen ‚offen‘.
* **Gefahr im Verzug und spätere Untersagung:** § 7a Abs 5 und § 10 Abs 4 Satz 1 erlauben die Vornahme ab Einlangen; wie sich das
  zu einer Untersagung oder einem eingeleiteten Genehmigungsverfahren verhält, sagt der Satz nicht. Ab dem Tag der Reaktion ist
  die Antwort `offen`.
* **Verstreichen:** Am letzten Tag der acht Wochen ist die Frist noch nicht verstrichen; erst am Tag darauf.
* **Nichtuntersagung:** Ist sie früher eingelangt, darf ab dem Tag des Einlangens gehandelt werden.
* **Frühjahr 2020:** Berührt die Frist den Zeitraum 22. März bis 30. April 2020, ist nach dem rechnerischen Ende offen
  (`behoerdenfrist`; COVID-19-VwBG).
* **§ 10 Abs 3 und Abs 4** gelten auch für die Anzeige nach § 10 Abs 2; § 10 kennt keine Ausnahme für
  umweltverträglichkeitsgeprüfte Vorhaben.
* **Ein `ja`** sagt nur, dass diese Bestimmungen nicht entgegenstehen, nicht, dass nach anderen Gesetzen nichts nötig ist.

* **Ausnahmen von der Anzeigepflicht** (§ 7a Abs 6, § 10 Abs 5) wirken nur, wo sonst eine Anzeige nötig wäre; die
  Genehmigung erheblicher Änderungen lassen sie unberührt.
* **Acht Wochen und wesentliche Änderung (`vornahmeErlaubt`):** Die Funktion kennt das Vorhaben nicht; sie gilt für die
  angezeigte Änderung. Ob das Schweigen auch eine Änderung freigibt, die nach § 10 Abs 1 ein Genehmigungsverfahren braucht und
  bloß angezeigt wurde, ist eine offene Lesart: Das ‚ja‘ setzt eine bloß anzeigepflichtige Änderung voraus.
* **Gemischter Fall in Betrieb** (nur wesentlich oder nur erheblich für die Dokumentation): in § 10 nicht geregelt, `offen`.
* **Annahme:** Der Tunnel fällt unter das Gesetz (§ 1, mehr als 500 m, Bundesstraße A oder S; siehe
  `AustrianLawLean.StrassentunnelSG.Geltung`).

## Geltungsbeginn

§ 7a gibt es erst seit 31. Dezember 2010; § 10 hatte bis dahin eine andere Fassung (`NOR40077261`). Die Funktionen
liefern für Stichtage vor dem 31. Dezember 2010 ‚nicht modelliert‘.

## Rechtsprechung

Siehe das Modul `AustrianLawLean.StrassentunnelSG.Geltung`: Die Treffer der Wortabfrage sagen nichts zu den hier
modellierten Paragraphen. Die Abfrage nach der Norm (§ 4) beim VwGH ergab keine Treffer, für §§ 7a und 10 ist sie nicht
gelungen. Dieses Modul zitiert keinen Rechtssatz.

## Befunde

* `verstreichen_tag_56`: Am 56. Tag nach dem Einlangen darf die angezeigte Änderung noch nicht vorgenommen werden, am
  57. Tag schon (`verstrichen_tag_57`), wenn das 56-Tage-Ende auf einen Werktag fällt.
* `untersagt_rechtzeitig_nie`: Eine innerhalb der acht Wochen untersagte Änderung darf nicht vorgenommen werden, außer
  bei Gefahr im Verzug (dann ab dem Tag der Untersagung offen); eine verspätete Untersagung macht das frühere Handeln nicht unzulässig (`untersagt_verspaetet`).
* `gefahr_im_verzug_sofort`: Bei Gefahr im Verzug darf schon ab dem Einlangen gehandelt werden, solange nicht untersagt oder ein
  Verfahren eingeleitet ist (`gefahr_und_untersagt_offen`).

## Nicht modelliert

* § 7a Abs 2 und 4, § 10 Abs 2 letzter Satz: Inhalt der Unterlagen und das Ermittlungsverfahren.
* § 7a Abs 6 und § 10 Abs 5: die Bestätigung eines Ziviltechnikers auf Verlangen der Behörde.
* § 7a Abs 8 (Kosten, wie § 7 Abs 5).
* § 10 Abs 2 Z 1 und 2 (Dokumentation an den Sicherheitsbeauftragten vorab und seine Stellungnahme).
* § 8 Abs 1 verweist für die Wiedereröffnung auf „§ 10 Abs. 2“, obwohl die Verfahren nach §§ 7 und 8 seit BGBl. I Nr. 111/2010
  in § 10 Abs 1 stehen (mutmaßlicher Verweisfehler, siehe die Fehlerseite); dieser Verweis wird nicht ausgewertet.
* Abweichungen von Nebenbestimmungen im Betrieb (§ 10 Abs 1): Ob auch sie wesentlich sein müssen, sagt der Satzbau nicht; für
  den gemischten Fall antwortet das Modell `offen`.
* Die Frage, ob eine Änderung wesentlich ist (Wertung), die Kriterien dafür.

@nicht-modelliert 20004722/p7a/abs6/satz2: Bestätigung auf Verlangen der Behörde, ohne Frist und Betrag
@nicht-modelliert 20004722/p10/abs3: Untersagung binnen acht Wochen: die Frist wirkt über die Vornahme (Abs 4), die Mitteilung und Kopie an die Einsatzdienste hat keine eigene Rechtsfolge
@nicht-modelliert 20004722/p7a/abs2: Genehmigungsmaßstab (Anforderungen und Stand der Technik) und Ermittlungsverfahren
@nicht-modelliert 20004722/p7a/abs4: Beilagen zum Antrag und zur Anzeige
@nicht-modelliert 20004722/p10/abs5/satz2: Bestätigung eines Ziviltechnikers auf Verlangen
@nicht-modelliert 20004722/p7a/abs8: Kostentragung wie § 7 Abs 5

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 7a und 10 StSG: Genehmigung, Anzeige, Acht-Wochen-Frist | `verstreichen_tag_56`, `verstrichen_tag_57`, `untersagt_rechtzeitig_nie`

namespace AustrianLawLean.StrassentunnelSG.Aenderungen

open AustrianLawLean.Grundlagen
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.GrundverkehrFrist (behoerdenfrist)
open AustrianLawLean.StrassentunnelSG.Geltung (fassungModelliert)

/-- Tunnel vor oder nach der Inbetriebnahme: § 7a oder § 10. -/
inductive Phase where
  /-- Vorentwurf genehmigt, Eröffnungsbescheid noch nicht erlassen (§ 7a). -/
  | vorInbetriebnahme
  /-- In Betrieb genommener Tunnel (§ 10). -/
  | inBetrieb
  deriving DecidableEq, Repr

/-- Weg einer Änderung. -/
inductive Weg where
  /-- § 7a Abs 1: Genehmigung; § 10 Abs 1: Verfahren gemäß § 7 und § 8. -/
  | genehmigung
  /-- § 7a Abs 3 oder § 10 Abs 2: Anzeige. -/
  | anzeige
  /-- Weder Genehmigung noch Anzeige (§ 7a Abs 6 oder § 10 Abs 5, § 7a Abs 7). -/
  | keinVerfahren
  /-- Ohne Wertung nicht entscheidbar. -/
  | offen
  /-- Stichtag vor der modellierten Fassung. -/
  | nichtModelliert
  deriving DecidableEq, Repr

/-- Eigenschaften einer beabsichtigten Änderung. -/
structure Vorhaben where
  /-- Wesentliche Änderung an Konstruktion, Ausstattung oder Betrieb. -/
  wesentlich : Wertung
  /-- Könnte die Tunnel-Sicherheitsdokumentation erheblich beeinflussen. -/
  dokumentationErheblich : Wertung
  /-- § 7a Abs 3: grundsätzlich genehmigungsfähig. -/
  genehmigungsfaehig : Wertung
  /-- § 7a Abs 3: voraussichtlich keine zusätzlichen Auflagen nötig. -/
  keineAuflagenNoetig : Wertung
  /-- § 7a Abs 6 (technische Ausführung oder Herstellung) oder § 10 Abs 5 (Instandhaltung). -/
  ausfuehrungOderInstandhaltung : Bool
  /-- Die Anforderungen (Gesetz, Stand der Technik, bei § 10 Abs 5 auch die Bescheide) sind gewahrt. -/
  anforderungenGewahrt : Wertung
  /-- § 7a Abs 7: für das Vorhaben wurde eine UVP nach dem UVP-G 2000 durchgeführt (nur für § 7a). -/
  uvpDurchgefuehrt : Bool

/-- „wesentliche“ Änderung, die die Dokumentation erheblich beeinflussen könnte (beide Merkmale). -/
def erheblich (v : Vorhaben) : Wertung := v.wesentlich.und v.dokumentationErheblich

/-- § 7a Abs 3: die Anzeige kann an die Stelle der Änderungsgenehmigung treten. -/
def anzeigefaehig (v : Vorhaben) : Wertung := v.genehmigungsfaehig.und v.keineAuflagenNoetig

/-- Keine Anzeigepflicht: technische Ausführung, Herstellung oder Instandhaltung bei gewahrten Anforderungen. -/
def ausgenommen (v : Vorhaben) : Wertung :=
  if v.ausfuehrungOderInstandhaltung then v.anforderungenGewahrt else .nein

/-- § 10 Abs 2: unwesentlich und die Dokumentation nicht erheblich beeinflussend (beide Merkmale). -/
def unerheblich (v : Vorhaben) : Wertung := v.wesentlich.nicht.und v.dokumentationErheblich.nicht

/-- Weg ohne die Ausnahmen von der Anzeigepflicht. In Betrieb ist der gemischte Fall (nur eines der beiden Merkmale)
weder in § 10 Abs 1 noch in Abs 2 geregelt: `offen`. -/
def grundweg (p : Phase) (v : Vorhaben) : Weg :=
  match p with
  | .vorInbetriebnahme => match erheblich v with
    | .nein => .keinVerfahren
    | .offen => .offen
    | .ja => match anzeigefaehig v with
      | .ja => .anzeige
      | .nein => .genehmigung
      | .offen => .offen
  | .inBetrieb =>
    if erheblich v == .ja then .genehmigung
    else if unerheblich v == .ja then .anzeige
    else .offen

/-- Der Weg einer Änderung nach § 7a (vor Inbetriebnahme) oder § 10 (in Betrieb). Vor der Inbetriebnahme ist bei
UVP-Vorhaben nichts nach § 7a zu tun (Abs 7). § 7a Abs 6 und § 10 Abs 5 befreien nur von der Anzeigepflicht, nicht von
der Genehmigung: Sie wirken nur, wo sonst eine Anzeige nötig wäre.
@key 20004722/p7a/abs1
@key 20004722/p7a/abs3
@key 20004722/p7a/abs6/satz1
@key 20004722/p7a/abs7
@key 20004722/p10/abs1
@key 20004722/p10/abs2
@key 20004722/p10/abs5/satz1 -/
def weg (stichtag : Datum) (p : Phase) (v : Vorhaben) : Weg :=
  if fassungModelliert stichtag then
    if p == .vorInbetriebnahme && v.uvpDurchgefuehrt then .keinVerfahren
    else match grundweg p v with
      | .anzeige => match ausgenommen v with
        | .ja => .keinVerfahren
        | .nein => .anzeige
        | .offen => .offen
      | w => w
  else
    .nichtModelliert

/-- Stand einer angezeigten Änderung. -/
structure Anzeige where
  /-- Tag des Einlangens der Anzeige bei der Behörde. -/
  eingelangt : Datum
  /-- Gefahr im Verzug erfordert die sofortige Vornahme. -/
  gefahrImVerzug : Wertung
  /-- Tag, an dem die Untersagung mitgeteilt wurde. -/
  untersagt : Option Datum
  /-- Tag, an dem ein Genehmigungsverfahren eingeleitet wurde. -/
  verfahrenEingeleitet : Option Datum
  /-- Tag, an dem die Nichtuntersagung beim Tunnel-Manager einlangte. -/
  nichtuntersagung : Option Datum

/-- Rechnerisches Ende der acht Wochen: derselbe Wochentag acht Wochen nach dem Einlangen. -/
def achtWochen (eingelangt : Datum) : Datum := eingelangt.plusTage 56

/-- Wirkung einer Untersagung oder Verfahrenseinleitung am Tag `u` auf den Tag `tag`: Innerhalb der acht Wochen
schließt sie die Vornahme aus. Danach (oder wenn offen ist, ob noch innerhalb) ändert sie vor ihrem Tag nichts; ab ihrem
Tag ist offen, was gilt, denn § 7a Abs 3 und § 10 Abs 3 regeln die verspätete Reaktion nicht. -/
def reaktion (eingelangt : Datum) (u : Option Datum) (tag : Datum) : Wertung :=
  match u with
  | none => .ja
  | some u => match behoerdenfrist eingelangt (achtWochen eingelangt) u with
    | .ja => .nein
    | _ => if Datum.lt tag u then .ja else .offen

/-- Ist bis zum Tag `tag` eine Reaktion der Behörde (Untersagung oder Verfahrenseinleitung) am Tag `u` erfolgt? -/
def reagiert (u : Option Datum) (tag : Datum) : Bool :=
  match u with
  | none => false
  | some u => Datum.le u tag

/-- Ein Tag vor dem Einlangen der Anzeige (Untersagung, Verfahren, Nichtuntersagung) ist unmöglich. -/
def vorEingang (a : Anzeige) (u : Option Datum) : Bool :=
  match u with
  | none => false
  | some u => Datum.lt u a.eingelangt

/-- § 7a Abs 5 und § 10 Abs 4: Darf die angezeigte Änderung am Tag `tag` vorgenommen werden? Bei Gefahr im Verzug ab dem
Einlangen, nach einer Untersagung oder Einleitung offen; sonst nur ohne rechtzeitige Untersagung und ohne rechtzeitig eingeleitetes Genehmigungsverfahren, nach
Verstreichen der acht Wochen oder früher nach Einlangen der Nichtuntersagung.
@key 20004722/p7a/abs5
@key 20004722/p10/abs4 -/
def vornahmeErlaubt (a : Anzeige) (tag : Datum) : Option Wertung :=
  if fassungModelliert tag && fassungModelliert a.eingelangt &&
      !(vorEingang a a.untersagt || vorEingang a a.verfahrenEingeleitet || vorEingang a a.nichtuntersagung) then
    some (
      if Datum.lt tag a.eingelangt then .nein
      else
        let abgewartet : Wertung :=
          if (a.nichtuntersagung.map fun n => Datum.le n tag) == some true then .ja
          else (behoerdenfrist a.eingelangt (achtWochen a.eingelangt) tag).nicht
        let ohneGefahr : Wertung :=
          (reaktion a.eingelangt a.untersagt tag).und
            ((reaktion a.eingelangt a.verfahrenEingeleitet tag).und abgewartet)
        let gefahr : Wertung :=
          if reagiert a.untersagt tag || reagiert a.verfahrenEingeleitet tag then a.gefahrImVerzug.und .offen
          else a.gefahrImVerzug
        gefahr.oder ohneGefahr)
  else
    none

/-! ## Sätze und Beispiele -/

private def t : Datum := ⟨2026, 12, 30⟩

private def v (w d g k : Wertung) : Vorhaben := ⟨w, d, g, k, false, .nein, false⟩

/-- Unwesentliche Änderung im Betrieb: Anzeige (Abs 2). -/
theorem betrieb_unwesentlich_anzeige : weg t .inBetrieb (v .nein .nein .ja .ja) = .anzeige := by decide

/-- Wesentliche Änderung im Betrieb mit erheblichem Einfluss: Verfahren nach §§ 7 und 8 (Abs 1). -/
theorem betrieb_wesentlich_verfahren : weg t .inBetrieb (v .ja .ja .ja .ja) = .genehmigung := by decide

/-- Vor Inbetriebnahme kann die Anzeige die Genehmigung ersetzen. -/
theorem vor_anzeige : weg t .vorInbetriebnahme (v .ja .ja .ja .ja) = .anzeige := by decide

/-- Sind Auflagen nötig, braucht es die Genehmigung. -/
theorem vor_genehmigung : weg t .vorInbetriebnahme (v .ja .ja .ja .nein) = .genehmigung := by decide

/-- Unwesentlich vor Inbetriebnahme: § 7a verlangt nichts. -/
theorem vor_unwesentlich : weg t .vorInbetriebnahme (v .nein .ja .ja .ja) = .keinVerfahren := by decide

/-- Nach einer UVP ist § 7a nicht anzuwenden, § 10 aber sehr wohl. -/
theorem uvp_nur_vorher :
    weg t .vorInbetriebnahme { v .ja .ja .ja .nein with uvpDurchgefuehrt := true } = .keinVerfahren ∧
    weg t .inBetrieb { v .ja .ja .ja .nein with uvpDurchgefuehrt := true } = .genehmigung := by decide

/-- Instandhaltung bei gewahrten Anforderungen ist nicht anzeigepflichtig. -/
theorem instandhaltung_frei :
    weg t .inBetrieb { v .nein .nein .nein .nein with ausfuehrungOderInstandhaltung := true, anforderungenGewahrt := .ja } =
      .keinVerfahren := by decide

/-- Sind die Anforderungen offen, bleibt der Weg offen. -/
theorem instandhaltung_offen :
    weg t .inBetrieb { v .nein .nein .nein .nein with ausfuehrungOderInstandhaltung := true, anforderungenGewahrt := .offen } =
      .offen := by decide

/-- Ob wesentlich, ist offen: auch der Weg. -/
theorem strassentunnelsg_weg_offen : weg t .inBetrieb (v .offen .ja .ja .ja) = .offen := by decide

/-- Vor 2011 nicht modelliert. -/
theorem weg_vor_2010 : weg ⟨2010, 12, 30⟩ .inBetrieb (v .ja .ja .ja .ja) = .nichtModelliert := by decide

/-- Anzeige am Mittwoch, 4. März 2026; acht Wochen enden Mittwoch, 29. April 2026. -/
private def a : Anzeige := ⟨⟨2026, 3, 4⟩, .nein, none, none, none⟩

/-- Am 56. Tag (29. April 2026) ist die Frist noch nicht verstrichen. -/
theorem verstreichen_tag_56 : vornahmeErlaubt a ⟨2026, 4, 29⟩ = some .nein := by decide

/-- Am Tag danach darf gehandelt werden. -/
theorem verstrichen_tag_57 : vornahmeErlaubt a ⟨2026, 4, 30⟩ = some .ja := by decide

/-- Fällt das Ende auf einen Samstag (Einlangen am Samstag, 7. März 2026), ist bis zum Montag offen. -/
theorem ende_samstag_offen :
    vornahmeErlaubt { a with eingelangt := ⟨2026, 3, 7⟩ } ⟨2026, 5, 4⟩ = some .offen ∧
    vornahmeErlaubt { a with eingelangt := ⟨2026, 3, 7⟩ } ⟨2026, 5, 5⟩ = some .ja ∧
    vornahmeErlaubt { a with eingelangt := ⟨2026, 3, 7⟩ } ⟨2026, 5, 2⟩ = some .nein := by decide

/-- Eine eingelangte Nichtuntersagung erlaubt das Handeln früher. -/
theorem nichtuntersagung_frueher :
    vornahmeErlaubt { a with nichtuntersagung := some ⟨2026, 3, 20⟩ } ⟨2026, 3, 20⟩ = some .ja ∧
    vornahmeErlaubt { a with nichtuntersagung := some ⟨2026, 3, 20⟩ } ⟨2026, 3, 19⟩ = some .nein := by decide

/-- Eine innerhalb der acht Wochen (hier am 30. März 2026) mitgeteilte Untersagung schließt die Vornahme auf Dauer aus. -/
theorem untersagt_rechtzeitig_nie :
    vornahmeErlaubt { a with untersagt := some ⟨2026, 3, 30⟩ } ⟨2026, 4, 30⟩ = some .nein ∧
    vornahmeErlaubt { a with untersagt := some ⟨2026, 3, 30⟩ } ⟨2027, 1, 15⟩ = some .nein := by decide

/-- Kommt die Untersagung erst nach den acht Wochen (15. Juni 2026), durfte vorher gehandelt werden; danach ist es offen. -/
theorem untersagt_verspaetet :
    vornahmeErlaubt { a with untersagt := some ⟨2026, 6, 15⟩ } ⟨2026, 4, 30⟩ = some .ja ∧
    vornahmeErlaubt { a with untersagt := some ⟨2026, 6, 15⟩ } ⟨2026, 6, 15⟩ = some .offen := by decide

/-- Ein rechtzeitig eingeleitetes Genehmigungsverfahren schließt die Vornahme aus. -/
theorem verfahren_eingeleitet_nein :
    vornahmeErlaubt { a with verfahrenEingeleitet := some ⟨2026, 4, 1⟩ } ⟨2027, 1, 15⟩ = some .nein := by decide

/-- Instandhaltung befreit nicht von der Genehmigung einer erheblichen Änderung (§ 10 Abs 1). -/
theorem instandhaltung_erheblich_genehmigung :
    weg t .inBetrieb { v .ja .ja .ja .nein with ausfuehrungOderInstandhaltung := true, anforderungenGewahrt := .ja } =
      .genehmigung := by decide

/-- Nur eines der beiden Merkmale: § 10 regelt den Fall nicht. -/
theorem betrieb_gemischt_offen :
    weg t .inBetrieb (v .ja .nein .ja .ja) = .offen ∧ weg t .inBetrieb (v .nein .ja .ja .ja) = .offen := by decide

/-- Bei Gefahr im Verzug darf ab dem Einlangen gehandelt werden (Wortlaut Abs 5 Satz 1). -/
theorem gefahr_im_verzug_sofort :
    vornahmeErlaubt { a with gefahrImVerzug := .ja } ⟨2026, 3, 4⟩ = some .ja ∧
    vornahmeErlaubt { a with gefahrImVerzug := .ja } ⟨2026, 3, 3⟩ = some .nein := by decide

/-- Untersagt die Behörde am 20. März 2026, ist es trotz Gefahr im Verzug ab diesem Tag offen, davor noch erlaubt; ebenso nach
    einem eingeleiteten Genehmigungsverfahren; eine Untersagung vor dem Einlangen ist unmöglich. -/
theorem gefahr_und_untersagt_offen :
    vornahmeErlaubt { a with gefahrImVerzug := .ja, untersagt := some ⟨2026, 3, 20⟩ } ⟨2026, 3, 19⟩ = some .ja ∧
    vornahmeErlaubt { a with gefahrImVerzug := .ja, untersagt := some ⟨2026, 3, 20⟩ } ⟨2026, 3, 20⟩ = some .offen ∧
    vornahmeErlaubt { a with gefahrImVerzug := .ja, verfahrenEingeleitet := some ⟨2026, 3, 20⟩ } ⟨2026, 4, 1⟩ = some .offen ∧
    vornahmeErlaubt { a with gefahrImVerzug := .offen, untersagt := some ⟨2026, 3, 20⟩ } ⟨2026, 4, 1⟩ = some .offen ∧
    vornahmeErlaubt { a with untersagt := some ⟨2026, 3, 3⟩ } ⟨2026, 4, 30⟩ = none ∧
    vornahmeErlaubt { a with verfahrenEingeleitet := some ⟨2026, 3, 3⟩ } ⟨2026, 4, 30⟩ = none ∧
    vornahmeErlaubt { a with nichtuntersagung := some ⟨2026, 3, 3⟩ } ⟨2026, 4, 30⟩ = none ∧
    vornahmeErlaubt { a with nichtuntersagung := some ⟨2026, 3, 4⟩ } ⟨2026, 3, 4⟩ = some .ja := by decide

/-- Frühjahr 2020: Nach dem rechnerischen Ende bleibt es offen. -/
theorem fruehjahr_2020 :
    vornahmeErlaubt { a with eingelangt := ⟨2020, 3, 2⟩ } ⟨2020, 5, 4⟩ = some .offen := by decide

end AustrianLawLean.StrassentunnelSG.Aenderungen
