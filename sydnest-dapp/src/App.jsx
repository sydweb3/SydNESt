import { useState } from 'react'
import { Button } from '@/components/ui/button.jsx'
import { Card, CardContent, CardDescription, CardHeader, CardTitle } from '@/components/ui/card.jsx'
import { Tabs, TabsContent, TabsList, TabsTrigger } from '@/components/ui/tabs.jsx'
import { Badge } from '@/components/ui/badge.jsx'
import { Building2, FileText, Users, Code, Award, Vote, Wallet } from 'lucide-react'
import './App.css'

function App() {
  const [connected, setConnected] = useState(false)
  const [sydneyBalance, setSydneyBalance] = useState(0)

  const connectWallet = () => {
    setConnected(true)
    setSydneyBalance(150) // Mock balance
  }

  const contributions = [
    { id: 1, type: 'Event', title: 'Web3 Meetup at Darling Harbour', score: 50, verified: true },
    { id: 2, type: 'Content', title: 'Article: DeFi in Sydney', score: 30, verified: true },
    { id: 3, type: 'Development', title: 'Smart Contract Audit Tool', score: 100, verified: false },
  ]

  const proposals = [
    { id: 1, title: 'Fund Sydney NFT Gallery', votes: 1200, required: 2000, status: 'Active' },
    { id: 2, title: 'Web3 Education Program', votes: 1800, required: 2000, status: 'Active' },
    { id: 3, title: 'Blockchain Hackathon 2025', votes: 2500, required: 2000, status: 'Passed' },
  ]

  return (
    <div className="min-h-screen bg-gradient-to-br from-blue-50 via-white to-purple-50 dark:from-gray-900 dark:via-gray-800 dark:to-gray-900">
      {/* Header */}
      <header className="border-b bg-white/80 dark:bg-gray-900/80 backdrop-blur-sm sticky top-0 z-50">
        <div className="container mx-auto px-4 py-4 flex justify-between items-center">
          <div className="flex items-center gap-3">
            <Building2 className="w-8 h-8 text-blue-600" />
            <div>
              <h1 className="text-2xl font-bold text-gray-900 dark:text-white">SydNESt</h1>
              <p className="text-xs text-gray-600 dark:text-gray-400">Sydney Web3 Community</p>
            </div>
          </div>
          <div className="flex items-center gap-4">
            {connected && (
              <div className="flex items-center gap-2 px-4 py-2 bg-blue-50 dark:bg-blue-900/20 rounded-lg">
                <Award className="w-5 h-5 text-blue-600" />
                <span className="font-semibold text-blue-900 dark:text-blue-300">{sydneyBalance} $SYDNEY</span>
              </div>
            )}
            <Button onClick={connectWallet} disabled={connected}>
              <Wallet className="w-4 h-4 mr-2" />
              {connected ? 'Connected' : 'Connect Wallet'}
            </Button>
          </div>
        </div>
      </header>

      {/* Hero Section */}
      <section className="container mx-auto px-4 py-16 text-center">
        <Badge className="mb-4 text-sm px-4 py-1">Community-Driven Web3 Platform</Badge>
        <h2 className="text-5xl font-bold mb-6 bg-gradient-to-r from-blue-600 to-purple-600 bg-clip-text text-transparent">
          Build Sydney's Web3 Future Together
        </h2>
        <p className="text-xl text-gray-600 dark:text-gray-300 max-w-3xl mx-auto mb-8">
          SydNESt rewards your contributions to the local Web3 ecosystem. Organize events, create content, 
          develop projects, and earn $SYDNEY tokens to govern our community.
        </p>
        <div className="flex gap-4 justify-center">
          <Button size="lg" className="text-lg px-8">
            Submit Contribution
          </Button>
          <Button size="lg" variant="outline" className="text-lg px-8">
            View Proposals
          </Button>
        </div>
      </section>

      {/* Stats Section */}
      <section className="container mx-auto px-4 py-12">
        <div className="grid grid-cols-1 md:grid-cols-4 gap-6">
          <Card className="hover:shadow-lg transition-shadow">
            <CardHeader className="pb-3">
              <CardTitle className="text-sm font-medium text-gray-600 dark:text-gray-400">Total Contributors</CardTitle>
            </CardHeader>
            <CardContent>
              <div className="text-3xl font-bold text-blue-600">248</div>
            </CardContent>
          </Card>
          <Card className="hover:shadow-lg transition-shadow">
            <CardHeader className="pb-3">
              <CardTitle className="text-sm font-medium text-gray-600 dark:text-gray-400">Contributions Verified</CardTitle>
            </CardHeader>
            <CardContent>
              <div className="text-3xl font-bold text-green-600">1,432</div>
            </CardContent>
          </Card>
          <Card className="hover:shadow-lg transition-shadow">
            <CardHeader className="pb-3">
              <CardTitle className="text-sm font-medium text-gray-600 dark:text-gray-400">$SYDNEY Distributed</CardTitle>
            </CardHeader>
            <CardContent>
              <div className="text-3xl font-bold text-purple-600">52.8K</div>
            </CardContent>
          </Card>
          <Card className="hover:shadow-lg transition-shadow">
            <CardHeader className="pb-3">
              <CardTitle className="text-sm font-medium text-gray-600 dark:text-gray-400">Projects Funded</CardTitle>
            </CardHeader>
            <CardContent>
              <div className="text-3xl font-bold text-orange-600">17</div>
            </CardContent>
          </Card>
        </div>
      </section>

      {/* Main Content */}
      <section className="container mx-auto px-4 py-12">
        <Tabs defaultValue="contributions" className="w-full">
          <TabsList className="grid w-full max-w-md mx-auto grid-cols-2 mb-8">
            <TabsTrigger value="contributions">My Contributions</TabsTrigger>
            <TabsTrigger value="proposals">Community Proposals</TabsTrigger>
          </TabsList>

          <TabsContent value="contributions">
            <div className="grid gap-4">
              {contributions.map((contribution) => (
                <Card key={contribution.id} className="hover:shadow-lg transition-shadow">
                  <CardHeader>
                    <div className="flex justify-between items-start">
                      <div className="flex items-center gap-3">
                        {contribution.type === 'Event' && <Users className="w-5 h-5 text-blue-600" />}
                        {contribution.type === 'Content' && <FileText className="w-5 h-5 text-green-600" />}
                        {contribution.type === 'Development' && <Code className="w-5 h-5 text-purple-600" />}
                        <div>
                          <CardTitle className="text-lg">{contribution.title}</CardTitle>
                          <CardDescription>{contribution.type} Contribution</CardDescription>
                        </div>
                      </div>
                      <Badge variant={contribution.verified ? 'default' : 'secondary'}>
                        {contribution.verified ? 'Verified' : 'Pending'}
                      </Badge>
                    </div>
                  </CardHeader>
                  <CardContent>
                    <div className="flex justify-between items-center">
                      <div className="flex items-center gap-2">
                        <Award className="w-5 h-5 text-yellow-500" />
                        <span className="font-semibold">{contribution.score} $SYDNEY</span>
                      </div>
                      {!contribution.verified && (
                        <span className="text-sm text-gray-500">Awaiting Senate verification</span>
                      )}
                    </div>
                  </CardContent>
                </Card>
              ))}
            </div>
          </TabsContent>

          <TabsContent value="proposals">
            <div className="grid gap-4">
              {proposals.map((proposal) => (
                <Card key={proposal.id} className="hover:shadow-lg transition-shadow">
                  <CardHeader>
                    <div className="flex justify-between items-start">
                      <div>
                        <CardTitle className="text-lg">{proposal.title}</CardTitle>
                        <CardDescription>Community Funding Proposal</CardDescription>
                      </div>
                      <Badge variant={proposal.status === 'Passed' ? 'default' : 'secondary'}>
                        {proposal.status}
                      </Badge>
                    </div>
                  </CardHeader>
                  <CardContent>
                    <div className="space-y-3">
                      <div>
                        <div className="flex justify-between text-sm mb-2">
                          <span className="text-gray-600 dark:text-gray-400">Votes Progress</span>
                          <span className="font-semibold">{proposal.votes} / {proposal.required}</span>
                        </div>
                        <div className="w-full bg-gray-200 dark:bg-gray-700 rounded-full h-2">
                          <div 
                            className="bg-blue-600 h-2 rounded-full transition-all"
                            style={{ width: `${Math.min((proposal.votes / proposal.required) * 100, 100)}%` }}
                          />
                        </div>
                      </div>
                      {proposal.status === 'Active' && (
                        <div className="flex gap-2">
                          <Button size="sm" className="flex-1">
                            <Vote className="w-4 h-4 mr-2" />
                            Vote For
                          </Button>
                          <Button size="sm" variant="outline" className="flex-1">
                            Vote Against
                          </Button>
                        </div>
                      )}
                    </div>
                  </CardContent>
                </Card>
              ))}
            </div>
          </TabsContent>
        </Tabs>
      </section>

      {/* Footer */}
      <footer className="border-t bg-white/80 dark:bg-gray-900/80 backdrop-blur-sm mt-16">
        <div className="container mx-auto px-4 py-8 text-center text-gray-600 dark:text-gray-400">
          <p className="mb-2">© 2025 SydNESt - Sydney Web3 Community Platform</p>
          <p className="text-sm">Powered by Aster Model | Built with ❤️ in Sydney</p>
        </div>
      </footer>
    </div>
  )
}

export default App
