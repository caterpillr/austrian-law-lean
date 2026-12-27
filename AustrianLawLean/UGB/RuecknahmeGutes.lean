import AustrianLawLean.Grundlagen.Wertung
import AustrianLawLean.Grundlagen.Datum
import AustrianLawLean.Grundlagen.Fristende
import AustrianLawLean.UGB.Lagergeschaeft
import AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung

/-!
# Rücknahme des Gutes, Verjährung und Lagerschein (§§ 422 bis 424 UGB)

Fassung: RIS, geltende Fassung vom 16. Dezember 2026, CC BY 4.0, UGB (Gesetzesnummer `10001702`): § 422 (`NOR40070046`), § 423 (`NOR40070047`), § 424 (`NOR40070048`).

Zum Fristende zusätzlich zitiert (RIS, nicht modelliert; Wortlaut nur in Begründungen): Art 5 Europäisches Übereinkommen über die Berechnung von Fristen (BGBl. Nr. 254/1983, `NOR12010626`), ABGB § 903 (`NOR12018627`).

Viertes Buch, Fünfter Abschnitt „Lagergeschäft“, zweiter Teil. Modelliert ist, wann der Lagerhalter die Rücknahme des Gutes verlangen kann: nicht vor dem Ablauf der bedungenen Lagerzeit und, falls keine bedungen ist, nicht vor dem Ablauf von drei Monaten nach der Einlieferung, sonst nur nach vorgängiger Kündigung mit einmonatiger Kündigungsfrist, bei wichtigem Grund jederzeit (§ 422); die Verjährung der Ansprüche gegen den Lagerhalter, die § 414 entsprechend folgt, und der Beginn bei gänzlichem Verlust mit der Anzeige (§ 423); und die Wirkung der Übergabe eines indossablen Lagerscheins (§ 424). Die Verjährung nach § 414 steht in `SpeditionFesteSpesenVerjaehrung` und wird hier wiederverwendet (Dauer, Beginn, Vorsatz, Aufrechnung nach Vollendung); die Fristenrechnung nach `Grundlagen.Fristende` (Sperre und Kündigungsfrist als reiner Zeitablauf, `Fristfunktion.zeitablauf`, ohne Verschiebung; ein vereinbarter Rücknahmetermin „bis …“ als Leistungstermin mit Handlung, `Fristfunktion.zivilrecht`, Art 5 EuFrÜb und § 903 Satz 3 ABGB; die Verjährung mit dem Fristende des Spediteurs) mit offenem Karfreitag. Der übrige Lagerhalterteil steht in `Lagergeschaeft`. Wo der Text einen unbestimmten Begriff nennt („wichtiger Grund“), ist es eine `Wertung`-Eingabe; wo er zu einem Fall schweigt, ist das Ergebnis `offen` oder `none`, nie `nein`, es sei denn, eine notwendige Bedingung der Vorschrift fehlt feststehend.

Zitate:
* **§ 422 UGB:**
  * § 422 Abs 1 Satz 1: „Der Lagerhalter kann nicht verlangen, daß der Einlagerer das Gut vor dem Ablaufe der bedungenen Lagerzeit und, falls eine solche nicht bedungen ist, daß er es vor dem Ablaufe von drei Monaten nach der Einlieferung zurücknehme.“
  * § 422 Abs 1 Satz 2: „Ist eine Lagerzeit nicht bedungen oder behält der Lagerhalter nach dem Ablaufe der bedungenen Lagerzeit das Gut auf dem Lager, so kann er die Rücknahme nur nach vorgängiger Kündigung unter Einhaltung einer Kündigungsfrist von einem Monate verlangen.“
  * § 422 Abs 2: „Der Lagerhalter ist berechtigt, die Rücknahme des Gutes vor dem Ablaufe der Lagerzeit und ohne Einhaltung einer Kündigungsfrist zu verlangen, wenn ein wichtiger Grund vorliegt.“
* **§ 423 UGB:**
  * § 423 Satz 1: „Auf die Verjährung der Ansprüche gegen den Lagerhalter wegen Verlustes, Minderung, Beschädigung oder verspäteter Ablieferung des Gutes finden die Vorschriften des § 414 entsprechende Anwendung.“
  * § 423 Satz 2: „Im Falle des gänzlichen Verlustes beginnt die Verjährung mit dem Ablaufe des Tages, an welchem der Lagerhalter dem Einlagerer Anzeige von dem Verluste macht.“
* **§ 424 UGB:**
  * § 424: „Ist von dem Lagerhalter ein Lagerschein ausgestellt, der durch Indossament übertragen werden kann, so hat, wenn das Gut von dem Lagerhalter übernommen ist, die Übergabe des Lagerscheins an denjenigen, welcher durch den Schein zur Empfangnahme des Gutes legitimiert wird, für den Erwerb von Rechten an dem Gute dieselben Wirkungen wie die Übergabe des Gutes.“

Quelle aller Zitate: Rechtsinformationssystem des Bundes (RIS), CC BY 4.0.

## Rechtsprechung

Abgefragt am 16. Dezember 2026, Justiz, mit Text, erste 10 Treffer: § 422 (0 Treffer), § 423 (0 Treffer), § 424 (0 Treffer). Nicht abgefragt: VwGH und VfGH. Zu den §§ 422 bis 424 keine Rechtssätze gefunden (0 Treffer heißt nur: unter „UGB §422“ usw. ist im RIS nichts verzeichnet; ob es Rechtsprechung gibt, die die Bestimmungen anders zitiert, ist nicht geprüft). Der Rechtssatz RS0132093 zur Verjährung der Ansprüche gegen den Frachtführer (zu § 439 abgefragt) betrifft nicht den Lagerhalter; er steht im Modul `Ablieferungshindernisse`.

## Spannungen

Keine Spannung zwischen Wortlaut und Rechtsprechung belegt (keine Rechtssätze).

**Wortlautfragen ohne Rechtssatz** (nicht als Spannung geführt):
* § 422 Abs 1 sagt, der Lagerhalter könne die Rücknahme „nur“ nach vorgängiger Kündigung „verlangen“, und nicht vor Ablauf der Lagerzeit: notwendige Bedingungen. Das Modell sagt, wenn eine fehlt, `nein`; sind alle erfüllt, sagt der Text nicht ausdrücklich, dass der Anspruch besteht (`offen`, `ruecknahmeNachAbs1`); nur der wichtige Grund (Abs 2) „berechtigt“ ausdrücklich zum Verlangen (`ja`).
* § 422 Abs 1 Satz 2 spricht von einer Kündigung, wenn der Lagerhalter das Gut „nach dem Ablaufe der bedungenen Lagerzeit“ auf dem Lager behält. Ob eine Kündigung schon während der bedungenen Lagerzeit wirkt, sagt der Text nicht; das Modell lässt die Wirkung einer Kündigung vor dem Ablauf offen (`kuendigungWirksam`).
* § 422 Abs 1: **Die bedungene Lagerzeit (Satz 1 Halbsatz 1), die Dreimonatsfrist (Halbsatz 2) und die Kündigungsfrist von einem Monat (Satz 2) sind reiner Zeitablauf** (Entscheidung des Maintainers vom 18. 12. 2026 nach `reviews/2026-12-18-fristende-lager-recherche.md`): Ein Ende an einem Samstag, Sonntag oder Feiertag rückt nicht auf den nächsten Werktag (`Fristfunktion.zeitablauf`, `Grundlagen.Fristende`; Voreinstellung der Eingabe `f` von `sperreAbgelaufen`, `kuendigungsfristAbgelaufen`, `ruecknahmeNachAbs1` und `ruecknahmeVerlangbar`). Die Gründe:
  * **Niemand muss vor dem Ende handeln.** Art 5 EuFrÜb verlängert eine Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“; § 903 Satz 3 ABGB verschiebt den „für die Abgabe einer Erklärung oder für eine Leistung bestimmte letzte Tag“. Nach § 422 Abs 1 ist der Lagerhalter bis zum Ende **gesperrt**: Sein Verlangen ist eine Handlung nach dem Ende, nicht vor dessen Ablauf. Die Rücknahme selbst schuldet der Einlagerer erst auf das Verlangen hin; einen für sie bestimmten letzten Tag nennt § 422 nicht.
  * **Der Erläuternde Bericht zum Übereinkommen** (ETS 76; kein authentisches Auslegungsinstrument) nimmt in Nr 30 Bestimmungen aus, nach denen ‚the mere passing of a certain period of time entails certain legal effects‘; Verträge auf bestimmte Dauer (Beispiel des Berichts: ein Mietvertrag über einen Monat ab 1. März, der am 31. März endet) sind nach Nr 9 bis 11 ‚clearly‘ keine Fristen im Sinn des Übereinkommens. Die bedungene Lagerzeit ist die Vertragsdauer, die Dreimonatsfrist die gesetzlich unterstellte Mindestlagerzeit, die Kündigungsfrist der Zeitraum zwischen Kündigung und Wirkung (Mindestdauer).
  * **Wer die Verschiebung tragen würde:** Der Lagerhalter, dessen Sperre sich verlängerte; der Einlagerer, den die Sperre schützt, muss vor dem Ende nichts tun. Nach OGH 10 ObS 90/20p (1. 9. 2020), Rn 17, soll die Verschiebung dagegen bewahren: »Derjenige, der fristgebunden handeln muss, soll davor bewahrt werden, entweder an einem Ruhetag tätig werden zu müssen oder die Frist nicht vollständig ausnützen zu können«; dieser Zweck ist hier nicht berührt.
  * **Zur Kündigungsfrist** (Zeitraum ab der Kündigung): OGH 4 Ob 18/75 (22. 4. 1975, AngG; dort durch zwingendes Recht begründet) sagt zur Kündigungsfrist: »Der Tag der Kündigungserklärung ist somit nicht der letzte Tag der Frist, sondern jener, der den Lauf der Frist auslöst.« Für die Berechnung ist § 902 ABGB maßgeblich. Eine Verschiebung des Endes dieses Zeitraums kennt die Entscheidung nicht; zur dispositiven Lage im UGB sagt sie nichts.
  * **Was diese Einordnung nicht trägt (ehrlich benannt):** Zu §§ 420, 422 UGB gibt es **keine Entscheidung** (RIS „UGB §422“ und „HGB §422“: Rechtssätze wie RS0062432, auch unter HGB § 422, und zu HGB § 420 RS0029501 und RS0062440, keiner zum Fristende). Die Einordnung ist eine **Übertragung vom Bericht** (er nennt Miet- und Dienstverträge, nicht den Lagervertrag) auf Gesetzestext und 10 ObS 90/20p. **OGH 10 ObS 160/20g** (26. 2. 2021) trägt sie nicht: Die Entscheidung sagt nur, dass eine Altersstufe keine ‚Frist‘ im Sinn des Übereinkommens ist (Rn 17 f), nichts zu Sperren, Mindestdauern oder Kündigungsfristen.
  * **Gegenansicht:** Man kann die bedungene Lagerzeit als ‚durch Vertrag bestimmte Frist‘ im Sinn des § 902 Abs 1 ABGB ansehen. Dann gilt § 903 Satz 2 („Die Rechtsfolgen der Nichterfüllung einer Verbindlichkeit oder eines Versäumnisses treten erst mit dem Ablauf des letzten Tages der Frist ein.“), und das ist mit dem Modell vereinbar (Verlangen erst am Tag nach dem Ende). Satz 3 verschiebt nur den für eine Erklärung oder Leistung bestimmten letzten Tag; das Ende der Lagerzeit ist keiner. Wer die Verschiebung dennoch rechnen will, wählt `Fristfunktion.zivilrecht` ausdrücklich (Vergleich, nicht herrschend; `ruecknahme_wochenende`). Für sie lässt sich auch der Satz vor dem Zweck in OGH 10 ObS 90/20p, Rn 17, anführen: »Normiert wird eine Ablaufhemmung für materiell-rechtliche (vorwärtsberechnete) Fristen des Privatrechts«; er sagt aber nicht, dass jede vorwärts berechnete Zeitspanne eine Frist mit Handlung ist.
* § 422 und ein **vereinbarter Rücknahmetermin** (‚Rücknahme bis zum 30. 6.‘): Das ist eine andere Tatsache als die bedungene Lagerzeit, nämlich ein **Leistungstermin mit Handlung**: Der Einlagerer muss bis zum Termin zurücknehmen. Für ihn gilt § 903 Satz 3 ABGB, der sich nach OGH RS0017537 (`ECLI:AT:OGH0002:1992:RS0017537`) »gleichermaßen auf Erklärungsfristen und Erklärungstermine (materiellrechtlicher Art)« bezieht, und Art 5 EuFrÜb: Ein Ende am Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag (`ruecknahmeterminEnde` mit `Fristfunktion.zivilrecht`, Karfreitag offen; Voraussetzung ist, dass die Parteien die Verschiebung nicht abbedungen haben, § 903 Satz 3 „vorbehaltlich gegenteiliger Vereinbarung“; dann `Fristfunktion.handlung Regel.keine`). Das Modell führt ihn als eigene Eingabe (`termin`), nie als Lesart von `sperreAbgelaufen`; § 422 selbst nennt einen solchen Termin nicht (zur Rechtsprechung zum Samstag-Ende einer Leistungsfrist siehe `Grundlagen.Fristende`). Der Unterschied zur Sperre: Am Tag nach dem Datum ist die Sperre immer abgelaufen (`sperre_am_folgetag_abgelaufen`), der Termin an einem Samstag aber noch nicht versäumt (`ruecknahmetermin_wochenende`).
* § 422 Abs 1 Satz 2 und ein vertraglicher **Kündigungstermin** (‚zum Quartalsende, Frist ein Monat‘): Er kommt in § 422 nicht vor und ist **nicht modelliert**. Der späteste Zugang der Kündigung wäre zurückberechnet (Art 1 Abs 1 letzter Satz EuFrÜb; Erläuternder Bericht Nr 17): Art 5 gilt dort nicht, und zu den Lesarten gehört nie der nächste Werktag. OGH 10 ObS 90/20p (Rn 23 bis 25) nennt die überwiegende Lehre (vorangehender Werktag) und lässt die Frage offen; Kolmasch lässt den freien Tag weder verlängernd noch verkürzend wirken. Das Modell hätte dafür `Fristfunktion.rueckwaerts`: das rechnerische Ende und der vorangehende Werktag, dazwischen `offen`. Zu zurückberechneten Fristen auch RS0116194.
* § 423 Satz 1 verweist auf § 414 „entsprechende“ Anwendung. Das Modell wendet § 414 Abs 1 bis 4 insgesamt an (Dauer ein Jahr und Verlängerung durch Vertrag, Beginn, Aufrechnung nach Vollendung, Vorsatz) und setzt nur den Beginn bei gänzlichem Verlust nach Satz 2 an die Stelle; eine vereinbarte Verkürzung bleibt wie dort `offen`.
* § 423 Satz 2 sagt nur, die Verjährung beginne bei gänzlichem Verlust „mit dem Ablaufe des Tages, an welchem der Lagerhalter dem Einlagerer Anzeige von dem Verluste macht“. Was ohne Anzeige gilt, sagt der Text nicht: Die Verjährung könnte nie beginnen, nach Satz 1 mit § 414 Abs 2 (Tag, an dem die Ablieferung hätte erfolgen müssen) laufen oder nach der allgemeinen Verjährung des ABGB (nicht modelliert). Das Modell führt die Lesart als Eingabe `OhneAnzeigeLesart` mit der Voreinstellung `.offen`: ohne Anzeige ist die Verjährung dann `offen`; `beginntNie` ergibt `nein` (nie verjährt), `beginntNachSatz1` rechnet wie bei § 414 Abs 2 (`verjaehrung_ohne_anzeige`). Mit Anzeige gilt Satz 2 unabhängig von der Lesart.
* § 424 nennt als Voraussetzungen einen durch Indossament übertragbaren Lagerschein, die Übernahme des Gutes und die Übergabe an den durch den Schein zur Empfangnahme Legitimierten; sind sie erfüllt, hat die Übergabe „dieselben Wirkungen wie die Übergabe des Gutes“ (`ja`); fehlt eine, folgt daraus nichts (`offen`).

## Befunde

* **Rücknahme (`ruecknahme_beispiele`, `ruecknahme_wichtiger_grund`, `ruecknahme_bedungene_lagerzeit`):** Vor Ablauf der Dreimonatsfrist (am Ende selbst und davor) kann die Rücknahme nicht verlangt werden; ohne Kündigung auch danach nicht; bei Kündigung muss auch die Kündigungsfrist von einem Monat abgelaufen sein. Ein wichtiger Grund berechtigt jederzeit.
* **Fristende am Wochenende (`ruecknahme_wochenende`):** Endet die Dreimonatsfrist an einem Samstag, rückt das Ende nicht (Voreinstellung `Fristfunktion.zeitablauf`): am Samstag noch gesperrt, ab Sonntag nicht mehr; nach `Fristfunktion.zivilrecht` (zum Vergleich, nicht herrschend) bis Montag gesperrt, ab Dienstag nicht mehr.
* **Vereinbarter Rücknahmetermin (`ruecknahmetermin_wochenende`, `ruecknahmetermin_karfreitag`, `sperre_am_folgetag_abgelaufen`, `ruecknahme_am_termin_rechtzeitig`):** Ein Termin ‚Rücknahme bis Samstag, 17. 4. 2027‘ ist ein Leistungstermin mit Handlung: Er rückt auf Montag, 19. 4. (rechtzeitig bis Montag, versäumt ab Dienstag), während die Sperre mit demselben Datum am Sonntag, 18. 4., schon abgelaufen ist. Ohne Verschiebung (abbedungen) ist der Termin ab Sonntag versäumt. Ein Termin am Karfreitag bleibt wegen der offenen Notifikation dazwischen `offen`.
* **Verjährung (`verjaehrung_beispiele`, `verjaehrung_verlust_anzeige`, `verjaehrung_ohne_anzeige`, `verjaehrung_wie_spediteur`):** Die Ansprüche verjähren in einem Jahr nach dem Beginn, den § 414 Abs 2 bestimmt; bei gänzlichem Verlust ab der Anzeige des Lagerhalters (ohne Anzeige je nach Lesart `offen`, nie oder wie Satz 1); Vorsatz nimmt die Vorschriften aus (`offen`).
* **Aufrechnung nach Vollendung (`aufrechnung_beispiele`):** Wie bei § 414 Abs 3 bleibt eine Anzeige oder ein gleichgestellter Schritt vor dem Ende der Verjährung erhalten, die Aufrechnung danach ist sonst ausgeschlossen.
* **Lagerschein (`lagerschein_beispiele`):** Die Übergabe wirkt wie die Übergabe des Gutes, wenn alle drei Voraussetzungen vorliegen.

**Annahmen:**
* Die Fristen rechnen in Kalendertagen nach `Grundlagen.Datum`; die Lagerzeit „bedungen“ ist als letzter Tag der Lagerzeit Eingabe; der Tag der Anzeige und der Einlieferung sind Eingaben.
* Die Verjährungsdauer ist in Monaten gerechnet (ein Jahr = 12 Monate), die vertragliche Verlängerung mindestens 12 Monate (wie bei § 414).

## Nicht modelliert

* Der Inhalt der Kündigung (Form, Zugang) und die Ausübung der Kündigung durch den Einlagerer; ein vertraglicher Kündigungstermin (späteste Kündigung: zurückberechnet, siehe „Spannungen“); die Geschäftsstunden bei der Rücknahme (§ 418 UGB, Art 3 Abs 2 EuFrÜb); die Rechtsfolgen einer Rücknahme (Herausgabe, Lagerkosten: `Lagergeschaeft`).
* Die Haftung des Lagerhalters dem Grunde und der Höhe nach und die Voraussetzungen der Aufrechnung nach dem ABGB; die Hemmung und Unterbrechung der Verjährung.
* Der Erwerb von Rechten am Gut selbst (§ 424: nur die Gleichstellung der Übergabe des Scheins mit der Übergabe des Gutes; der Rechtserwerb im Einzelnen nach dem ABGB).

Keine Rechtsauskunft. Siehe README.
-/

-- Modultabelle: §§ 422 bis 424 UGB (Rücknahme des Gutes mit Kündigungsfrist und wichtigem Grund, Verjährung wie beim Spediteur mit Beginn bei gänzlichem Verlust, Übergabe des Lagerscheins) | `ruecknahme_beispiele`, `ruecknahme_wochenende`, `ruecknahmetermin_wochenende`, `ruecknahme_wichtiger_grund`, `verjaehrung_beispiele`, `verjaehrung_verlust_anzeige`, `lagerschein_beispiele`

namespace AustrianLawLean.UGB.RuecknahmeGutes

open AustrianLawLean.Grundlagen (Datum)
open AustrianLawLean.Grundlagen.Wertung (Wertung)
open AustrianLawLean.Grundlagen.Fristende (Ende Regel Fristfunktion argKalender)
open AustrianLawLean.UGB.SpeditionFesteSpesenVerjaehrung (Schadensart)

/-! ## § 422: Rücknahme des Gutes -/

/-- Der letzte Tag der Sperre nach § 422 Abs 1 Satz 1: der letzte Tag der bedungenen Lagerzeit, falls eine bedungen ist, sonst das rechnerische Ende von drei Monaten nach der Einlieferung. -/
def sperreEnde (einlieferung : Datum) (bedungenesEnde : Option Datum) : Datum :=
  match bedungenesEnde with
  | some e => e
  | none => Datum.plusMonate einlieferung 3

/-- § 422 Abs 1 Satz 1: Der Lagerhalter kann nicht verlangen, dass der Einlagerer das Gut vor dem Ablauf der bedungenen Lagerzeit und, falls keine bedungen ist, vor dem Ablauf von drei Monaten nach der Einlieferung zurücknehme: Ist die Sperre am `tag` abgelaufen? `nein` bis zum Ende einschließlich, `ja` danach; die Sperre ist reiner Zeitablauf (Voreinstellung `Fristfunktion.zeitablauf`): Der Lagerhalter ist gesperrt und muss vor dem Ende nichts tun, ein Ende an einem freien Tag rückt nicht (Art 5 EuFrÜb: Frist, „vor deren Ablauf eine Handlung vorzunehmen ist“; Erläuternder Bericht zum EuFrÜb, Nr 9 bis 11 und Nr 30; OGH 10 ObS 90/20p Rn 17; keine Entscheidung zu § 422 UGB, siehe Dateikopf). Mit `Fristfunktion.zivilrecht` rückt das Ende nach Art 5 EuFrÜb (Vergleich), bei offenem Karfreitag dazwischen `offen`. Eine vereinbarte Rücknahme „bis …“ ist kein Fall dieser Funktion (`ruecknahmeterminEnde`).
    @key p422/abs1/satz1 -/
def sperreAbgelaufen (einlieferung : Datum) (bedungenesEnde : Option Datum) (tag : Datum) (f : Fristfunktion := Fristfunktion.zeitablauf) : Wertung :=
  Lagergeschaeft.zeitraumAbgelaufen (sperreEnde einlieferung bedungenesEnde) tag f

/-- § 422 Abs 1 Satz 2: Ist eine Lagerzeit nicht bedungen oder behält der Lagerhalter nach dem Ablauf der bedungenen Lagerzeit das Gut auf dem Lager, ist eine Kündigung erforderlich.
    @key p422/abs1/satz2 -/
def kuendigungErforderlich (bedungenesEnde : Option Datum) (gutNachAblaufBehalten : Bool) : Bool :=
  bedungenesEnde.isNone || gutNachAblaufBehalten

/-- § 422 Abs 1 Satz 2: Wirkt die Kündigung am Tag `kuendigung`? Bei einer bedungenen Lagerzeit nur, wenn sie nach deren Ablauf erklärt wurde (`ja`); davor oder am letzten Tag der Lagerzeit sagt der Text nichts (`offen`); ohne bedungene Lagerzeit jederzeit (`ja`).
    @key p422/abs1/satz2 -/
def kuendigungWirksam (bedungenesEnde : Option Datum) (kuendigung : Datum) : Wertung :=
  match bedungenesEnde with
  | none => .ja
  | some e => if Datum.lt e kuendigung then .ja else .offen

/-- § 422 Abs 1 Satz 2: Ist die Kündigungsfrist von einem Monat (Monatsfrist ab der Kündigung) am `tag` abgelaufen? Das ist der Zeitraum zwischen Kündigung und Wirkung, also Zeitablauf ohne Verschiebung (Voreinstellung `Fristfunktion.zeitablauf`; Gründe wie bei `sperreAbgelaufen`; zur Kündigungsfrist OGH 4 Ob 18/75, AngG, dort durch zwingendes Recht begründet, keine Entscheidung zum UGB). Ein vertraglicher Kündigungstermin ist nicht modelliert (zurückberechnet, siehe Dateikopf).
    @key p422/abs1/satz2 -/
def kuendigungsfristAbgelaufen (kuendigung tag : Datum) (f : Fristfunktion := Fristfunktion.zeitablauf) : Wertung :=
  Lagergeschaeft.zeitraumAbgelaufen (Datum.plusMonate kuendigung 1) tag f

/-- § 422 Abs 1: Die notwendigen Bedingungen für das Verlangen der Rücknahme (ohne wichtigen Grund): Sperre abgelaufen und, wo eine Kündigung erforderlich ist, eine wirksame Kündigung, deren Frist abgelaufen ist. Fehlt eine feststehend, `nein`; sind sie erfüllt, sagt der Text nicht, dass der Anspruch besteht (`offen`, „nur“ ist eine notwendige Bedingung).
    @key p422/abs1/satz1, p422/abs1/satz2 -/
def ruecknahmeNachAbs1 (einlieferung : Datum) (bedungenesEnde : Option Datum) (gutNachAblaufBehalten : Bool)
    (kuendigungAm : Option Datum) (tag : Datum) (f : Fristfunktion := Fristfunktion.zeitablauf) : Wertung :=
  let sperre := sperreAbgelaufen einlieferung bedungenesEnde tag f
  let kuendigung :=
    if kuendigungErforderlich bedungenesEnde gutNachAblaufBehalten then
      (match kuendigungAm with
        | none => Wertung.nein
        | some k => Wertung.und (kuendigungWirksam bedungenesEnde k) (kuendigungsfristAbgelaufen k tag f))
    else Wertung.ja
  Wertung.und (Wertung.und sperre kuendigung) .offen

/-- § 422 Abs 2: Der Lagerhalter ist berechtigt, die Rücknahme des Gutes vor dem Ablauf der Lagerzeit und ohne Einhaltung einer Kündigungsfrist zu verlangen, wenn ein wichtiger Grund vorliegt: Ein wichtiger Grund (`ja`) berechtigt, auch wenn Abs 1 `nein` sagt (feststehend schlägt offen); sonst gilt Abs 1.
    @key p422/abs2 -/
def ruecknahmeVerlangbar (einlieferung : Datum) (bedungenesEnde : Option Datum) (gutNachAblaufBehalten : Bool)
    (kuendigungAm : Option Datum) (wichtigerGrund : Wertung) (tag : Datum) (f : Fristfunktion := Fristfunktion.zeitablauf) : Wertung :=
  Wertung.oder (ruecknahmeNachAbs1 einlieferung bedungenesEnde gutNachAblaufBehalten kuendigungAm tag f) wichtigerGrund

/-- Beispiele (Einlieferung am Freitag, 15. 1. 2027; die Dreimonatsfrist endet am Donnerstag, 15. 4. 2027): Ohne Kündigung ist die Rücknahme nie verlangbar; mit Kündigung am 1. 2. 2027 (Frist bis 1. 3. 2027) ist sie am Ende der Sperre selbst `nein`, am Tag danach `offen`; mit Kündigung am 20. 3. 2027 (Frist bis 20. 4. 2027) am 20. 4. noch `nein`, am 21. 4. `offen`. -/
theorem ruecknahme_beispiele :
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false none ⟨2027, 6, 1⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 15⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 16⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 3, 20⟩) ⟨2027, 4, 16⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 3, 20⟩) ⟨2027, 4, 20⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ none false (some ⟨2027, 3, 20⟩) ⟨2027, 4, 21⟩ = .offen := by decide +kernel

/-- Beispiel (Ende am Wochenende, Zeitablauf ohne Verschiebung): Einlieferung am Sonntag, 17. 1. 2027; die Sperre endet rechnerisch am Samstag, 17. 4. 2027 und rückt nicht (Voreinstellung `Fristfunktion.zeitablauf`): am Samstag noch gesperrt, ab Sonntag, 18. 4., abgelaufen. Mit früher Kündigung (alle Bedingungen erfüllt; der Anspruch selbst bleibt offen): am Samstag `nein`, am Sonntag `offen`. Zum Vergleich nach `Fristfunktion.zivilrecht` (Art 5 EuFrÜb, wenn man die Regel für Handlungsfristen auch hier anwendete; nicht herrschend) endet sie am Montag, 19. 4.: bis Montag `nein`, am Dienstag `ja`. Nach `Fristfunktion.handlung Regel.abgb903` endet sie am Samstag wie ohne Verschiebung (§ 903 Satz 3 ABGB nennt den Samstag nicht). -/
theorem ruecknahme_wochenende :
    sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 17⟩ = .nein ∧ sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 18⟩ = .ja ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 19⟩ Fristfunktion.zivilrecht = .nein ∧ sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 20⟩ Fristfunktion.zivilrecht = .ja ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 17⟩ (Fristfunktion.handlung Regel.abgb903) = .nein ∧ sperreAbgelaufen ⟨2027, 1, 17⟩ none ⟨2027, 4, 18⟩ (Fristfunktion.handlung Regel.abgb903) = .ja ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 17⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 18⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 19⟩ Fristfunktion.zivilrecht = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 17⟩ none false (some ⟨2027, 2, 1⟩) ⟨2027, 4, 20⟩ Fristfunktion.zivilrecht = .offen := by decide +kernel

/-- Beispiele zur bedungenen Lagerzeit (letzter Tag Mittwoch, 30. 6. 2027): Wird das Gut nicht über das Ende hinaus behalten, braucht es keine Kündigung, aber die Sperre muss abgelaufen sein; wird es behalten, braucht es eine Kündigung nach dem Ablauf (am 10. 7. 2027, Frist bis 10. 8. 2027); eine Kündigung davor (1. 6. 2027) bleibt `offen`. -/
theorem ruecknahme_bedungene_lagerzeit :
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) false none ⟨2027, 6, 30⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) false none ⟨2027, 7, 1⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true none ⟨2027, 7, 1⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true (some ⟨2027, 7, 10⟩) ⟨2027, 8, 10⟩ = .nein ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true (some ⟨2027, 7, 10⟩) ⟨2027, 8, 11⟩ = .offen ∧
    ruecknahmeNachAbs1 ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true (some ⟨2027, 6, 1⟩) ⟨2027, 8, 11⟩ = .offen ∧
    kuendigungWirksam (some ⟨2027, 6, 30⟩) ⟨2027, 6, 30⟩ = .offen ∧ kuendigungWirksam (some ⟨2027, 6, 30⟩) ⟨2027, 7, 1⟩ = .ja ∧
    kuendigungWirksam none ⟨2027, 1, 16⟩ = .ja := by decide +kernel

/-- Der wichtige Grund (`ja`) berechtigt jederzeit, auch vor dem Ende der Sperre und ohne Kündigung; ist er verneint, gilt Abs 1 allein; ist er offen, bleibt ein `nein` aus Abs 1 offen. -/
theorem ruecknahme_wichtiger_grund :
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false none .ja ⟨2027, 1, 20⟩ = .ja ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false none .nein ⟨2027, 1, 20⟩ = .nein ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false none .offen ⟨2027, 1, 20⟩ = .offen ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ (some ⟨2027, 6, 30⟩) true none .nein ⟨2027, 7, 1⟩ = .nein ∧
    ruecknahmeVerlangbar ⟨2027, 1, 15⟩ none false (some ⟨2027, 2, 1⟩) .nein ⟨2027, 4, 16⟩ = .offen := by decide +kernel

/-! ## Ein vereinbarter Rücknahmetermin (‚Rücknahme bis …‘) -/

/-- Das Ende eines **vereinbarten Rücknahmetermins** (‚Rücknahme bis zum `termin`‘): ein Leistungstermin, bis zu dem der Einlagerer das Gut zurücknehmen muss, also eine Frist, **vor deren Ablauf eine Handlung vorzunehmen ist** (Art 5 EuFrÜb; § 903 Satz 3 ABGB: der „für eine Leistung bestimmte letzte Tag“; OGH RS0017537: Erklärungsfristen und Erklärungstermine). Voreinstellung `Fristfunktion.zivilrecht` (`handlung Regel.zivilrecht`): Ein Termin an einem Samstag, Sonntag oder Feiertag rückt auf den nächsten Werktag, bei offenem Karfreitag dazwischen `offen`. Haben die Parteien die Verschiebung abbedungen (§ 903 Satz 3 „vorbehaltlich gegenteiliger Vereinbarung“), wählt der Aufrufer `Fristfunktion.handlung Regel.keine`. Das ist eine eigene Eingabe, keine Lesart der Sperre (`sperreAbgelaufen`: Zeitablauf, kein Termin). § 422 UGB regelt diesen Termin nicht; er steht hier, weil er mit der Lagerzeit verwechselt wird. -/
def ruecknahmeterminEnde (termin : Datum) (f : Fristfunktion := Fristfunktion.zivilrecht) : Ende :=
  f.ende (argKalender .offen) termin.toTag

/-- Ist die Rücknahme am `tag` noch rechtzeitig, also nicht nach dem Ende des vereinbarten Rücknahmetermins (`ruecknahmeterminEnde`)? `ja` bis zum Ende einschließlich, `nein` danach, bei offenem Karfreitag dazwischen `offen`. -/
def ruecknahmeRechtzeitig (termin tag : Datum) (f : Fristfunktion := Fristfunktion.zivilrecht) : Wertung :=
  (ruecknahmeterminEnde termin f).rechtzeitig tag.toTag

/-- Beispiel (vereinbarte Rücknahme bis Samstag, 17. 4. 2027): Der Leistungstermin mit Handlung rückt nach Art 5 EuFrÜb auf Montag, 19. 4. 2027: Die Rücknahme ist am Samstag, Sonntag und Montag rechtzeitig (`ja`), am Dienstag nicht mehr (`nein`). Ohne Verschiebung (abbedungen: `Fristfunktion.handlung Regel.keine`) ist sie am Samstag rechtzeitig und ab Sonntag nicht mehr; nach `Regel.abgb903` bleibt es beim Samstag (§ 903 Satz 3 nennt ihn nicht). **Der Unterschied zur Sperre** mit demselben Datum als Lagerzeitende: Am Sonntag, 18. 4., ist die Sperre schon abgelaufen (`ja`: der Lagerhalter darf verlangen), die Rücknahme aber noch rechtzeitig (`ja`). Am Freitag, 16. 4., ist dagegen beides wie erwartet (Sperre `nein`, Rücknahme rechtzeitig `ja`). -/
theorem ruecknahmetermin_wochenende :
    ruecknahmeterminEnde ⟨2027, 4, 17⟩ = .am (Datum.toTag ⟨2027, 4, 19⟩) ∧ ruecknahmeterminEnde ⟨2027, 4, 17⟩ (Fristfunktion.handlung Regel.keine) = .am (Datum.toTag ⟨2027, 4, 17⟩) ∧
    ruecknahmeRechtzeitig ⟨2027, 4, 17⟩ ⟨2027, 4, 17⟩ = .ja ∧ ruecknahmeRechtzeitig ⟨2027, 4, 17⟩ ⟨2027, 4, 18⟩ = .ja ∧
    ruecknahmeRechtzeitig ⟨2027, 4, 17⟩ ⟨2027, 4, 19⟩ = .ja ∧ ruecknahmeRechtzeitig ⟨2027, 4, 17⟩ ⟨2027, 4, 20⟩ = .nein ∧
    ruecknahmeRechtzeitig ⟨2027, 4, 17⟩ ⟨2027, 4, 17⟩ (Fristfunktion.handlung Regel.keine) = .ja ∧
    ruecknahmeRechtzeitig ⟨2027, 4, 17⟩ ⟨2027, 4, 18⟩ (Fristfunktion.handlung Regel.keine) = .nein ∧
    ruecknahmeRechtzeitig ⟨2027, 4, 17⟩ ⟨2027, 4, 18⟩ (Fristfunktion.handlung Regel.abgb903) = .nein ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ (some ⟨2027, 4, 17⟩) ⟨2027, 4, 16⟩ = .nein ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ (some ⟨2027, 4, 17⟩) ⟨2027, 4, 17⟩ = .nein ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ (some ⟨2027, 4, 17⟩) ⟨2027, 4, 18⟩ = .ja ∧
    sperreAbgelaufen ⟨2027, 1, 17⟩ (some ⟨2027, 4, 17⟩) ⟨2027, 4, 19⟩ = .ja := by decide +kernel

/-- Beispiel (vereinbarte Rücknahme bis Freitag, 26. 3. 2027, Karfreitag): Ob der Karfreitag noch als freier Tag gilt, ist offen (Issue #832, `Grundlagen.Fristende`). Am Karfreitag selbst ist die Rücknahme rechtzeitig (`ja`); am Samstag, 27. 3., und bis Dienstag, 30. 3. (nach dem Ostermontag), `offen`; ab Mittwoch, 31. 3., nicht mehr (`nein`). Abbedungen (`Fristfunktion.handlung Regel.keine`) ist sie ab Samstag versäumt. -/
theorem ruecknahmetermin_karfreitag :
    ruecknahmeterminEnde ⟨2027, 3, 26⟩ = .offen (Datum.toTag ⟨2027, 3, 26⟩) (Datum.toTag ⟨2027, 3, 30⟩) ∧
    ruecknahmeRechtzeitig ⟨2027, 3, 26⟩ ⟨2027, 3, 26⟩ = .ja ∧ ruecknahmeRechtzeitig ⟨2027, 3, 26⟩ ⟨2027, 3, 27⟩ = .offen ∧
    ruecknahmeRechtzeitig ⟨2027, 3, 26⟩ ⟨2027, 3, 30⟩ = .offen ∧ ruecknahmeRechtzeitig ⟨2027, 3, 26⟩ ⟨2027, 3, 31⟩ = .nein ∧
    ruecknahmeRechtzeitig ⟨2027, 3, 26⟩ ⟨2027, 3, 27⟩ (Fristfunktion.handlung Regel.keine) = .nein := by decide +kernel

/-- **Am Tag nach dem Datum ist die Sperre immer abgelaufen** (für jedes gültige Datum ab 1600 und jede Einlieferung): Das Ende der bedungenen Lagerzeit rückt nicht (Zeitablauf, Voreinstellung). Ein vereinbarter Rücknahmetermin mit demselben Datum rückt dagegen an einem freien Tag (`ruecknahmetermin_wochenende`): Am Tag nach dem Datum ist er dann noch nicht versäumt. Der Satz trennt die beiden Tatsachen. -/
theorem sperre_am_folgetag_abgelaufen (einlieferung d : Datum) (hd : d.gueltig = true) (h1600 : 1600 ≤ d.jahr) :
    sperreAbgelaufen einlieferung (some d) (Datum.folgetag d) = .ja := by
  simp only [sperreAbgelaufen, sperreEnde, Lagergeschaeft.zeitraumAbgelaufen, Lagergeschaeft.zeitraumEnde,
    Fristfunktion.ende, Ende.rechtzeitig, Datum.toTag_folgetag d hd h1600]
  have h : decide (Datum.toTag d + 1 ≤ Datum.toTag d) = false := by simp
  simp [h]
  rfl

/-- **Am Terminstag selbst ist die Rücknahme immer rechtzeitig** (für jedes Datum und jede Fristfunktion mit Handlung): Eine Verschiebung rückt das Ende nie vor den Terminstag (`Grundlagen.Fristende.handlung_nie_frueher`). -/
theorem ruecknahme_am_termin_rechtzeitig (termin : Datum) (r : Regel) :
    ruecknahmeRechtzeitig termin termin (Fristfunktion.handlung r) = .ja := by
  apply AustrianLawLean.Grundlagen.Fristende.rechtzeitig_ja_wenn_le_frueh
  exact AustrianLawLean.Grundlagen.Fristende.handlung_nie_frueher r _ _

/-! ## § 423: Verjährung -/

/-- Worauf sich der Anspruch gegen den Lagerhalter stützt: gänzlicher Verlust des Gutes (Satz 2), oder ein anderer Schaden (Minderung, Beschädigung, verspätete Ablieferung, teilweiser Verlust: Satz 1 mit § 414 Abs 2). -/
inductive Anspruchsgrund where
  /-- Gänzlicher Verlust des Gutes. -/
  | gaenzlicherVerlust
  /-- Ein anderer Schaden. -/
  | anderer (art : Schadensart)
  deriving DecidableEq, Repr

/-- Die Lesarten zu § 423 Satz 2, wenn bei gänzlichem Verlust keine Anzeige des Lagerhalters vorliegt: Der Text sagt nur, wann die Verjährung mit Anzeige beginnt, nicht, was ohne sie gilt. Das Modell entscheidet nicht (Voreinstellung `.offen`). -/
inductive OhneAnzeigeLesart where
  /-- Offen, ob und wann die Verjährung ohne Anzeige beginnt (Voreinstellung). -/
  | offen
  /-- Ohne Anzeige beginnt die Verjährung nie. -/
  | beginntNie
  /-- Ohne Anzeige beginnt sie nach Satz 1 mit § 414 Abs 2 an dem Tag, an dem die Ablieferung hätte erfolgen müssen. -/
  | beginntNachSatz1
  deriving DecidableEq, Repr

/-- § 423 Satz 1 und 2: Der Beginn der Verjährung: bei gänzlichem Verlust mit Anzeige der Ablauf des Tages der Anzeige des Verlustes an den Einlagerer; ohne Anzeige sagt der Text nichts: je nach Lesart `none` (`offen`, `beginntNie`: es gibt keinen Beginn) oder wie nach § 414 Abs 2 (`beginntNachSatz1`); bei anderen Schäden nach § 414 Abs 2 (entsprechend).
    @key p423/t1/satz1, p423/t1/satz2 -/
def verjaehrungsbeginn (g : Anspruchsgrund) (ablieferung ablieferungHaetteSeinMuessen : Datum) (anzeigeDesVerlustes : Option Datum)
    (l : OhneAnzeigeLesart := .offen) : Option Datum :=
  match g with
  | .gaenzlicherVerlust =>
    (match anzeigeDesVerlustes with
      | some a => some a
      | none =>
        (match l with
          | .beginntNachSatz1 => some (SpeditionFesteSpesenVerjaehrung.verjaehrungsbeginn .verlust ablieferung ablieferungHaetteSeinMuessen)
          | _ => none))
  | .anderer art => some (SpeditionFesteSpesenVerjaehrung.verjaehrungsbeginn art ablieferung ablieferungHaetteSeinMuessen)

/-- § 423 Satz 1 (mit § 414 Abs 1): Das Ende der Verjährung: Beginn plus die Dauer in Monaten (zwölf oder die vertraglich verlängerte), mit dem auf den nächsten Werktag verschobenen Fristende (`OGGesellschafterpflichten.verjaehrungsende`); `none`, wenn sie nicht oder nicht bestimmbar beginnt oder die vereinbarte Dauer nicht geregelt ist.
    @key p423/t1/satz1 -/
def verjaehrungsende (g : Anspruchsgrund) (ablieferung ablieferungHaetteSeinMuessen : Datum) (anzeigeDesVerlustes : Option Datum)
    (vereinbarteMonate : Option Nat) (l : OhneAnzeigeLesart := .offen) : Option Ende :=
  match verjaehrungsbeginn g ablieferung ablieferungHaetteSeinMuessen anzeigeDesVerlustes l,
    SpeditionFesteSpesenVerjaehrung.dauerInMonaten vereinbarteMonate with
  | some b, some m => some (OGGesellschafterpflichten.verjaehrungsende (Datum.plusMonate b m))
  | _, _ => none

/-- § 423 (mit § 414 Abs 1 und 4): Ist der Anspruch am `tag` verjährt? Bei Vorsatz des Lagerhalters gelten die Vorschriften nicht (`offen`); beginnt die Verjährung bei gänzlichem Verlust ohne Anzeige nicht bestimmbar, `offen` (Lesart `offen`) oder `nein` (Lesart `beginntNie`); ist die vereinbarte Dauer nicht geregelt, `offen`; sonst `nein` bis zum Ende, `ja` danach, dazwischen `offen`.
    @key p423/t1/satz1, p423/t1/satz2 -/
def anspruchVerjaehrt (g : Anspruchsgrund) (ablieferung ablieferungHaetteSeinMuessen : Datum) (anzeigeDesVerlustes : Option Datum)
    (vereinbarteMonate : Option Nat) (lagerhalterHandeltVorsaetzlich : Bool) (tag : Datum) (l : OhneAnzeigeLesart := .offen) : Wertung :=
  if lagerhalterHandeltVorsaetzlich then .offen
  else match verjaehrungsbeginn g ablieferung ablieferungHaetteSeinMuessen anzeigeDesVerlustes l with
    | none => (match l with | .beginntNie => .nein | _ => .offen)
    | some _ =>
      (match verjaehrungsende g ablieferung ablieferungHaetteSeinMuessen anzeigeDesVerlustes vereinbarteMonate l with
        | none => .offen
        | some e => Wertung.nicht (e.rechtzeitig tag.toTag))

/-- § 423 Satz 1 (mit § 414 Abs 3): Die Aufrechnung nach der Vollendung der Verjährung ist ausgeschlossen, wenn vorher keine Anzeige abgesendet und kein gleichgestellter Schritt gesetzt wurde: wie beim Spediteur (`SpeditionFesteSpesenVerjaehrung.aufrechnungAusgeschlossen`); beginnt die Verjährung nicht oder ist die Dauer nicht geregelt (`none`), ist die Frage offen.
    @key p423/t1/satz1 -/
def aufrechnungAusgeschlossen (e : Option Ende) (lagerhalterHandeltVorsaetzlich : Bool) (aufrechnungstag : Datum) (anzeigeTag : Option Datum) : Wertung :=
  match e with
  | none => .offen
  | some e => SpeditionFesteSpesenVerjaehrung.aufrechnungAusgeschlossen e lagerhalterHandeltVorsaetzlich aufrechnungstag anzeigeTag

/-- Beispiele (Beschädigung, Ablieferung am Montag, 15. 3. 2027): Wie beim Spediteur endet die Verjährung am Mittwoch, 15. 3. 2028: am Ende selbst nicht verjährt, am Tag danach verjährt; bei Vorsatz `offen`; eine vereinbarte Dauer von elf Monaten ist `offen`. -/
theorem verjaehrung_beispiele :
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none false ⟨2028, 3, 15⟩ = .nein ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none false ⟨2028, 3, 16⟩ = .ja ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none true ⟨2028, 3, 16⟩ = .offen ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none (some 11) false ⟨2028, 3, 16⟩ = .offen ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none (some 24) false ⟨2029, 3, 15⟩ = .nein ∧
    anspruchVerjaehrt (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none (some 24) false ⟨2029, 3, 16⟩ = .ja := by decide +kernel

/-- Beispiele zum gänzlichen Verlust (§ 423 Satz 2) mit Anzeige: Die Verjährung beginnt mit der Anzeige des Lagerhalters am 10. 5. 2027 (Montag) und endet am 10. 5. 2028 (Mittwoch); die Lesart zur fehlenden Anzeige spielt dabei keine Rolle. -/
theorem verjaehrung_verlust_anzeige :
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 10⟩ = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 11⟩ = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 10⟩ .beginntNie = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none false ⟨2028, 5, 11⟩ .beginntNachSatz1 = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) none true ⟨2028, 5, 11⟩ = .offen ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ (some ⟨2027, 5, 10⟩) = some ⟨2027, 5, 10⟩ := by decide +kernel

/-- Ohne Anzeige sagt der Text nichts (`verjaehrung_ohne_anzeige`): Mit der Voreinstellung (`.offen`) ist die Verjährung zu jedem Zeitpunkt `offen`; nach der Lesart `beginntNie` nie verjährt (`nein`); nach der Lesart `beginntNachSatz1` beginnt sie am Tag, an dem die Ablieferung hätte erfolgen müssen (hier 3. 5. 2027), und endet am 3. 5. 2028: am Ende selbst nicht verjährt, am Tag danach verjährt. Die Lesarten gehen auseinander (2030: `offen`, `nein`, `ja`). -/
theorem verjaehrung_ohne_anzeige :
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ = .offen ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ .offen = .offen ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ .beginntNie = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2030, 1, 1⟩ .beginntNachSatz1 = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2028, 5, 3⟩ .beginntNachSatz1 = .nein ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none false ⟨2028, 5, 4⟩ .beginntNachSatz1 = .ja ∧
    anspruchVerjaehrt .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none none true ⟨2028, 5, 4⟩ .beginntNie = .offen ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none = none ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none .beginntNie = none ∧
    verjaehrungsbeginn .gaenzlicherVerlust ⟨2027, 3, 15⟩ ⟨2027, 5, 3⟩ none .beginntNachSatz1 = some ⟨2027, 5, 3⟩ := by decide +kernel

/-- Ein anderer Schaden als der gänzliche Verlust verjährt beim Lagerhalter wie beim Spediteur (§ 423 Satz 1: „entsprechende Anwendung“ von § 414): Das Ergebnis ist das von `SpeditionFesteSpesenVerjaehrung.verjaehrt` (ohne Vorsatz). -/
theorem verjaehrung_wie_spediteur (art : Schadensart) (abl haette : Datum) (anzeige : Option Datum) (m : Option Nat) (tag : Datum) :
    anspruchVerjaehrt (.anderer art) abl haette anzeige m false tag =
      SpeditionFesteSpesenVerjaehrung.verjaehrt art abl haette m false tag := by
  simp only [anspruchVerjaehrt, verjaehrungsbeginn, verjaehrungsende, SpeditionFesteSpesenVerjaehrung.verjaehrt,
    SpeditionFesteSpesenVerjaehrung.endeDerVerjaehrung]
  cases SpeditionFesteSpesenVerjaehrung.dauerInMonaten m <;> simp

theorem aufrechnung_beispiele :
    aufrechnungAusgeschlossen none false ⟨2028, 3, 16⟩ none = .offen ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) false ⟨2028, 3, 16⟩ none = .ja ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) false ⟨2028, 3, 16⟩ (some ⟨2028, 3, 15⟩) = .nein ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) false ⟨2028, 3, 15⟩ none = .nein ∧
    aufrechnungAusgeschlossen (verjaehrungsende (.anderer .beschaedigung) ⟨2027, 3, 15⟩ ⟨2027, 4, 1⟩ none none) true ⟨2028, 3, 16⟩ none = .offen := by decide +kernel

/-! ## § 424: Übergabe des Lagerscheins -/

/-- § 424: Ist ein durch Indossament übertragbarer Lagerschein ausgestellt und das Gut vom Lagerhalter übernommen, hat die Übergabe des Scheins an den durch ihn zur Empfangnahme Legitimierten für den Erwerb von Rechten an dem Gut dieselben Wirkungen wie die Übergabe des Gutes (`ja`); fehlt eine Voraussetzung, folgt daraus nichts (`offen`).
    @key p424/t1 -/
def uebergabeWieGutUebergabe (lagerscheinDurchIndossamentUebertragbar gutVomLagerhalterUebernommen scheinAnLegitimiertenUebergeben : Bool) : Wertung :=
  if lagerscheinDurchIndossamentUebertragbar && gutVomLagerhalterUebernommen && scheinAnLegitimiertenUebergeben then .ja else .offen

theorem lagerschein_beispiele :
    uebergabeWieGutUebergabe true true true = .ja ∧ uebergabeWieGutUebergabe false true true = .offen ∧
    uebergabeWieGutUebergabe true false true = .offen ∧ uebergabeWieGutUebergabe true true false = .offen := by decide

end AustrianLawLean.UGB.RuecknahmeGutes
