---
titel: IO § 176 Z 1 verweist auf „§ 78 Abs. 4“, der Absatz ist seit 5. 4. 2020 aufgehoben
bestimmung: § 176 Z 1 Insolvenzordnung (IO), Sonderregelungen bei Eigenverwaltung, mit § 78 IO (Benachrichtigungen von der Eröffnung)
art: Verweis auf eine aufgehobene Stelle (Aufhebung des Ziels im Verweis nicht nachgezogen)
issue: 1354
modul: AustrianLawLean/IO/Sanierungsverwalter.lean
kurz: § 176 Z 1 schließt bei Eigenverwaltung § 78 Abs 4 (Verständigung der Banken) aus; diesen Absatz gibt es seit BGBl. I Nr. 24/2020 nicht mehr.
---

## Wortlaut vorher und nachher

§ 176 heute (`NOR40118010`, Fassung vom 24. 12. 2026, seit 1. 7. 2010 unverändert):

> § 176 Z 1: „Der Schuldner ist berechtigt, alle Sendungen nach § 78 Abs. 2 entgegenzunehmen; § 78 Abs. 4 ist nicht anzuwenden.“

Bis 4. April 2020 hatte § 78 einen Abs 4 (`NOR40117936`), das Ziel des Verweises:

> § 78 Abs. 4 (alt): „Kreditinstitute und Verwahrungsanstalten, bei denen der Schuldner allein oder gemeinsam mit anderen ein Depot, ein Guthaben, ein Konto oder ein Schrankfach hat, sind von der Eröffnung des Insolvenzverfahrens mit dem Auftrag zu benachrichtigen, Verfügungen hierüber nur mit Zustimmung des Gerichtes zu vollziehen.“

Seit 5. April 2020 (`NOR40222709`, auch die Fassung vom 24. 12. 2026) endet § 78 mit dem Vermerk:

> § 78 (Schluss): „(Anm.: Abs. 4 und 5 aufgehoben durch Art. 33 Z 2, BGBl. I Nr. 24/2020)“

## Was ungereimt ist

§ 176 Z 1 nimmt die Eigenverwaltung von einer Regel aus, die es nicht mehr gibt. Eine Folge ist nicht erkennbar: Banken werden heute in keinem Insolvenzverfahren mehr nach dieser Bestimmung verständigt. Der erste Halbsatz (Post nach § 78 Abs 2) trifft sein Ziel weiterhin.

Eine Übergangsregel, nach der der alte Abs 4 weitergilt, enthält der Antragstext zu Art. 33 nicht. Die Benachrichtigung war an die Eröffnung geknüpft und kommt für neue Verfahren nicht mehr in Betracht.

## Aussage der Materialien

Der Initiativantrag 403/A XXVII. GP (4. COVID-19-Gesetz) begründet die Aufhebung zu Art. 33: „Ebenso verhält es sich mit der Verständigung nach § 78 Abs. 4, weil die Kreditinstitute im Anlassfall ohnehin eine Abfrage in der Insolvenzdatei vornehmen.“ § 176 kommt im Antrag nicht vor. Dass die Anpassung übersehen wurde, ist daher ein Schluss, keine Aussage der Materialien.

Rechtsprechung: keine gefunden (RIS Justiz, 24. 12. 2026: Rechtssätze zu § 176 IO 0 Treffer; Suche in den Entscheidungstexten nach „§ 176 Z 1 IO“ 0 Treffer).

## Was das Modell tut

`IO.Sanierungsverwalter` (`giltTrotzdem`) rechnet bei Eigenverwaltung nur, dass die Postsperre nicht gilt. Die frühere Verständigung der Banken ist nicht gerechnet, auch nicht in `IO.Sicherung`. Issue #1354.
